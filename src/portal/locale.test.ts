// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import { beforeAll, describe, expect, test } from "bun:test";
import { render as compiledRender } from "../../i18n/generated/esm/transparency/api.mjs";
import {
	type LocaleRuntime,
	PACKAGED_LOCALES,
	hreflangFor,
	htmlLang,
	localeAutonym,
	localeSlug,
	orderedPackagedLocales,
	withLocale,
} from "../../i18n/lookup";
import { buildPortalModel } from "../legacy/adapter";
import {
	homeHeroExplainer,
	productDoesNotProve,
	productDoesProve,
	productPlainSummary,
} from "../legacy/copy";
import { FORBIDDEN_HEADERS, HTML_HEADERS } from "../legacy/response-policy";
import {
	FakeFetcher,
	TEST_KEY_FILENAME,
	type ThrowawayKeypair,
	generateThrowawayKeypair,
	seedProductChain,
} from "../legacy/test-helpers";
import type { PortalModelResult } from "../legacy/types";
import { buildV2Model, parseExpectation } from "../v2view/build";
import { appsSeparateLine, homePublicationDeclarationA } from "../v2view/copy";
import {
	buildFixture,
	fixtureFetcher,
	fixtureMigrationFetcher,
} from "../v2view/fixture.test-support";
import type { V2Model } from "../v2view/types";
import { foreignActiveResources } from "./active-resources";
import { collectHrefs, handle, renderAll } from "./handle";
import { recordPlatforms } from "./pages";
import { STYLESHEET_PATH, parseLocalePrefix, versionPath } from "./routes";
import { buildSitemap } from "./sitemap";
import {
	productDisplay,
	verifyCommand,
	verifyReleaseCommand,
	verifyReleaseRecordCommand,
	verifyV2Command,
} from "./vocab";
import { handleWorkerRequest } from "./worker-handler";

const ALL_TEN = [
	"en-US",
	"de",
	"es-419",
	"fr",
	"hi",
	"it",
	"my",
	"te",
	"th",
	"zh-Hans",
] as const;

const NOW = new Date("2026-09-08T12:00:00.000Z");
const BUILD_AT = new Date("2026-09-07T12:00:00.000Z");
const BASE = {
	metadataBase: "https://transparency.solstone.app/staging/v2/metadata",
	targetsBase: "https://transparency.solstone.app/staging/v2/targets",
};

/** Synthetic multi-locale runtime wrapping en-US output with a locale tag so multi-locale behavior is tested independently of which catalogs are packaged. */
function syntheticRuntime(
	packaged: readonly string[] = ALL_TEN,
	override?: (
		locale: string,
		id: string,
		base: string,
		useIsolating: boolean,
	) => string,
): LocaleRuntime {
	return {
		packaged,
		render(locale, messageId, args, options) {
			const useIsolating = options?.useIsolating ?? true;
			const base = compiledRender("en-US", messageId, args ?? [], {
				useIsolating,
			});
			if (override) return override(locale, messageId, base, useIsolating);
			return locale === "en-US" ? base : `[${locale}] ${base}`;
		},
	};
}

const SINGLE_RUNTIME: LocaleRuntime = {
	packaged: ["en-US"],
	render: (locale, id, args, options) =>
		compiledRender(locale, id, args, options),
};

function stripPicker(html: string): string {
	return html.replace(/<details class="lang-picker">[\s\S]*?<\/details>/g, "");
}

function footerHtml(html: string): string {
	const start = html.indexOf("<footer");
	const end = html.indexOf("</footer>");
	expect(start).toBeGreaterThan(-1);
	expect(end).toBeGreaterThan(start);
	return html.slice(start, end);
}

function withoutCanonical(html: string): string {
	return html.replace(/<link rel="canonical" href="[^"]+">/g, "");
}

function alternateLinks(html: string): { hreflang: string; href: string }[] {
	return [
		...html.matchAll(
			/<link rel="alternate" hreflang="([^"]+)" href="([^"]+)">/g,
		),
	].map((m) => ({ hreflang: m[1] ?? "", href: m[2] ?? "" }));
}

function assertNoForbidden(headers: Readonly<Record<string, string>>): void {
	const lowered = Object.keys(headers).map((k) => k.toLowerCase());
	for (const forbidden of FORBIDDEN_HEADERS) {
		expect(lowered).not.toContain(forbidden.toLowerCase());
	}
}

let kp: ThrowawayKeypair;
let v1: PortalModelResult;
let v1WithFailure: PortalModelResult;
let v1Collided: PortalModelResult;
let v2Verified: V2Model;
let v2Unverified: V2Model;
let v2WithGap: V2Model;
let v2WithCustomWitness: V2Model;

beforeAll(async () => {
	kp = await generateThrowawayKeypair();
	const fetcher = new FakeFetcher();
	fetcher.setText(`releases/keys/${TEST_KEY_FILENAME}`, kp.pubKeyText);
	await seedProductChain(fetcher, kp, "journal", "solstone-journal");
	await seedProductChain(fetcher, kp, "linux", "solstone-linux");
	v1 = await buildPortalModel(fetcher, new Date("2026-06-01T00:00:00Z"));
	if (!v1.ok) throw new Error("expected default v1 model");

	const failFetcher = new FakeFetcher();
	failFetcher.setText(`releases/keys/${TEST_KEY_FILENAME}`, kp.pubKeyText);
	await seedProductChain(failFetcher, kp, "journal", "solstone-journal", {
		versions: ["0.0.1"],
	});
	await seedProductChain(failFetcher, kp, "linux", "solstone-linux", {
		versions: ["0.0.1"],
	});
	failFetcher.setBytes(
		"releases/solstone-linux/v/0.0.1/ledger-entry.json",
		new TextEncoder().encode("not-json"),
	);
	v1WithFailure = await buildPortalModel(
		failFetcher,
		new Date("2026-06-01T00:00:00Z"),
		{ journal: ["0.0.1"], linux: ["0.0.1"] },
	);

	const colFetcher = new FakeFetcher();
	colFetcher.setText(`releases/keys/${TEST_KEY_FILENAME}`, kp.pubKeyText);
	await seedProductChain(colFetcher, kp, "journal", "solstone-journal", {
		versions: ["0.0.1"],
	});
	v1Collided = await buildPortalModel(
		colFetcher,
		new Date("2026-06-01T00:00:00Z"),
		{ journal: ["0.0.1", "0.0.1"], linux: [] },
	);

	const relBase = "https://updates.solstone.app/solstone-journal/release/2.0.0";
	const fixture = await buildFixture({
		buildAt: BUILD_AT,
		releases: [
			{
				product: "solstone-journal",
				version: "2.0.0",
				artifacts: [
					{
						url: `${relBase}/solstone-journal-2.0.0-linux-x86_64.tar.gz`,
						length: 10,
						sha256: "a".repeat(64),
					},
					{
						url: `${relBase}/solstone-journal-2.0.0-macos-arm64.tar.gz`,
						length: 20,
						sha256: "b".repeat(64),
					},
					{
						url: `${relBase}/solstone-journal-2.0.0-windows-x86_64-setup.exe`,
						length: 30,
						sha256: "c".repeat(64),
					},
				],
			},
		],
	});
	const rawVerified = await buildV2Model({
		...BASE,
		rootBytes: fixture.rootBytes,
		now: NOW,
		fetcher: fixtureFetcher(fixture.files),
		migrationFetcher: fixtureMigrationFetcher(fixture.legacyObjects),
	});
	// Round-trip through JSON to match disk snapshot serialization.
	v2Verified = JSON.parse(JSON.stringify(rawVerified)) as V2Model;

	const defaultExpectation = parseExpectation("solstone-journal@2.1.0");
	const customExpectation = parseExpectation(
		"solstone-linux@2.1.0:operator custom basis",
	);
	if (!defaultExpectation || !customExpectation) {
		throw new Error("expected valid parsed expectations");
	}
	const rawGap = await buildV2Model({
		...BASE,
		rootBytes: fixture.rootBytes,
		now: NOW,
		fetcher: fixtureFetcher(fixture.files),
		migrationFetcher: fixtureMigrationFetcher(fixture.legacyObjects),
		expectations: [defaultExpectation, customExpectation],
	});
	v2WithGap = JSON.parse(JSON.stringify(rawGap)) as V2Model;

	const rawCustomWitness = await buildV2Model({
		...BASE,
		rootBytes: fixture.rootBytes,
		now: NOW,
		fetcher: fixtureFetcher(fixture.files),
		witnesses: [
			{
				label: "custom witness literal",
				url: "https://solpbc.org/transparency/tuf-root.txt",
			},
		],
	});
	v2WithCustomWitness = JSON.parse(JSON.stringify(rawCustomWitness)) as V2Model;

	const expiredFixture = await buildFixture({
		buildAt: new Date("2026-08-01T00:00:00.000Z"),
		releases: [{ product: "solstone-journal", version: "2.0.0" }],
	});
	const rawUnverified = await buildV2Model({
		...BASE,
		rootBytes: expiredFixture.rootBytes,
		now: NOW,
		fetcher: fixtureFetcher(expiredFixture.files),
	});
	v2Unverified = JSON.parse(JSON.stringify(rawUnverified)) as V2Model;
});

describe("request-time lookup (no module-load t() freeze)", () => {
	test("copy, vocab, platform words, proveColumns defaults, titles, witnesses, and gap basis vary per locale", () => {
		const rt = syntheticRuntime();
		const enSnap = withLocale(
			"en-US",
			() => ({
				hero: homeHeroExplainer(),
				display: productDisplay("journal"),
				winSummary: productPlainSummary("windows"),
				prove: productDoesProve("journal"),
				doesNot: productDoesNotProve("linux"),
				v2Decl: homePublicationDeclarationA(),
				appsSep: appsSeparateLine(),
				platforms:
					v2Verified.state === "verified" &&
					v2Verified.software[0]?.kind === "release"
						? recordPlatforms(v2Verified.software[0])
						: [],
			}),
			rt,
		);
		const deSnap = withLocale(
			"de",
			() => ({
				hero: homeHeroExplainer(),
				display: productDisplay("journal"),
				winSummary: productPlainSummary("windows"),
				prove: productDoesProve("journal"),
				doesNot: productDoesNotProve("linux"),
				v2Decl: homePublicationDeclarationA(),
				appsSep: appsSeparateLine(),
				platforms:
					v2Verified.state === "verified" &&
					v2Verified.software[0]?.kind === "release"
						? recordPlatforms(v2Verified.software[0])
						: [],
			}),
			rt,
		);
		expect(deSnap.hero).not.toBe(enSnap.hero);
		expect(deSnap.display).not.toBe(enSnap.display);
		expect(deSnap.winSummary).not.toBe(enSnap.winSummary);
		expect(deSnap.prove).not.toBe(enSnap.prove);
		expect(deSnap.doesNot).not.toBe(enSnap.doesNot);
		expect(deSnap.v2Decl).not.toBe(enSnap.v2Decl);
		expect(deSnap.appsSep).not.toBe(enSnap.appsSep);
		expect(deSnap.platforms).toHaveLength(3);
		expect(enSnap.platforms).toEqual([
			"mac (ARM64)",
			"windows (x64)",
			"linux (x64)",
		]);
		expect(deSnap.platforms.map((p) => p.slice(p.indexOf("(")))).toEqual([
			"(ARM64)",
			"(x64)",
			"(x64)",
		]);
		expect(deSnap.platforms).not.toEqual(enSnap.platforms);

		// JSON-round-tripped default witnesses localize in both verified and unverified V2 models.
		for (const model of [v2Verified, v2Unverified]) {
			const keysDe = withLocale(
				"en-US",
				() => handle("/de/keys/", v1, model),
				rt,
			);
			expect(keysDe.body).toContain(
				"[de] the pinned root in the public verifier repository",
			);
			expect(keysDe.body).toContain("[de] the witness log on solpbc.org");
		}
		// Custom operator witness label stays verbatim.
		const keysCustom = withLocale(
			"en-US",
			() => handle("/de/keys/", v1, v2WithCustomWitness),
			rt,
		);
		expect(keysCustom.body).toContain("<bdi>custom witness literal</bdi>");
		expect(keysCustom.body).not.toContain("[de] custom witness literal");

		// JSON-round-tripped default gap basis localizes; custom gap basis stays verbatim.
		const journalGapDe = withLocale(
			"en-US",
			() => handle("/de/software/journal/", v1, v2WithGap),
			rt,
		);
		expect(journalGapDe.body).toContain("[de] named as expected at build time");
		const linuxGapDe = withLocale(
			"en-US",
			() => handle("/de/software/linux/", v1, v2WithGap),
			rt,
		);
		expect(linuxGapDe.body).toContain("operator custom basis");
		expect(linuxGapDe.body).not.toContain("[de] operator custom basis");

		// proveColumns default headings and product/version titles route through catalog.
		const v1JournalDe = withLocale(
			"en-US",
			() => handle("/de/software/journal/", v1),
			rt,
		);
		expect(v1JournalDe.body).toContain("<h3>[de] what this proves</h3>");
		expect(v1JournalDe.body).toContain(
			"<h3>[de] what this does not prove</h3>",
		);
		expect(v1JournalDe.body).toContain("<title>[de] ");

		const v2VerDe = withLocale(
			"en-US",
			() => handle("/de/software/journal/2.0.0/", v1, v2Verified),
			rt,
		);
		expect(v2VerDe.body).toContain("<title>[de] ");

		const winUnvDe = withLocale(
			"en-US",
			() => handle("/de/software/windows/", v1, v2Unverified),
			rt,
		);
		expect(winUnvDe.body).toContain("<title>[de] ");

		const failDe = withLocale(
			"en-US",
			() => handle("/de/software/linux/0.0.1/", v1WithFailure),
			rt,
		);
		expect(failDe.body).toContain("<title>[de] ");
	});
});

describe("verifier shell command isolation", () => {
	test("negative twin emits FSI/PDI when useIsolating is true, and all four helpers suppress it even in RTL", () => {
		const rawIsolated = compiledRender(
			"en-US",
			"trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren",
			[["filename", "k.pub"]],
			{ useIsolating: true },
		);
		expect(rawIsolated).toMatch(/[\u2068\u2069]/);

		const rt = syntheticRuntime(["en-US", "de", "ar"], (loc, _id, base, iso) =>
			iso ? `\u2068${loc}:${base}\u2069` : base,
		);
		for (const loc of ["de", "ar"]) {
			withLocale(
				loc,
				() => {
					const cmds = [
						verifyCommand("k.pub"),
						verifyV2Command(BASE.metadataBase, BASE.targetsBase),
						verifyReleaseCommand(BASE.metadataBase, BASE.targetsBase),
						verifyReleaseRecordCommand(
							BASE.metadataBase,
							BASE.targetsBase,
							"solstone-journal",
							"2.0.0",
						),
					];
					for (const cmd of cmds) {
						expect(cmd).not.toContain("\u2068");
						expect(cmd).not.toContain("\u2069");
					}
				},
				rt,
			);
		}
		// Control: ordinary RTL prose still requests useIsolating = true.
		const rtlProse = withLocale("ar", () => homeHeroExplainer(), rt);
		expect(rtlProse).toContain("\u2068");
	});
});

describe("prefix routing, 301 normalization, and worker forwarding", () => {
	test("handles canonical slugs, 301 aliases, double slashes, percent-encoding, and asset exclusions", async () => {
		const rt = syntheticRuntime();
		expect(parseLocalePrefix("/", ALL_TEN)).toEqual({
			kind: "bare",
			path: "/",
		});
		expect(parseLocalePrefix("//de/", ALL_TEN)).toEqual({
			kind: "bare",
			path: "//de/",
		});
		expect(parseLocalePrefix("/%64%65/", ALL_TEN)).toEqual({
			kind: "bare",
			path: "/%64%65/",
		});
		expect(parseLocalePrefix("/DE", ALL_TEN)).toEqual({
			kind: "redirect",
			location: "/de/",
		});
		expect(parseLocalePrefix("/DE/", ALL_TEN)).toEqual({
			kind: "redirect",
			location: "/de/",
		});
		expect(parseLocalePrefix("/DE/software/?x=1", ALL_TEN)).toEqual({
			kind: "redirect",
			location: "/de/software/?x=1",
		});
		expect(parseLocalePrefix("/DE//evil.example", ALL_TEN)).toEqual({
			kind: "redirect",
			location: "/de//evil.example/",
		});
		expect(parseLocalePrefix("/zh-Hans/keys", ALL_TEN)).toEqual({
			kind: "redirect",
			location: "/zh-hans/keys/",
		});
		expect(parseLocalePrefix("/en-US", ALL_TEN)).toEqual({
			kind: "redirect",
			location: "/en/",
		});
		expect(parseLocalePrefix("/en-us/verify/", ALL_TEN)).toEqual({
			kind: "redirect",
			location: "/en/verify/",
		});
		expect(
			parseLocalePrefix("/DE/software/journal/1.0%252e22", ALL_TEN),
		).toEqual({
			kind: "redirect",
			location: "/de/software/journal/1.0%252e22/",
		});
		// Reject CR/LF header injection in redirect tail.
		expect(parseLocalePrefix("/DE/foo\r\nSet-Cookie: a=1", ALL_TEN)).toEqual({
			kind: "bare",
			path: "/DE/foo\r\nSet-Cookie: a=1",
		});

		// Percent-encoded version segment survives explicit prefix routing verbatim.
		const encFetcher = new FakeFetcher();
		encFetcher.setText(`releases/keys/${TEST_KEY_FILENAME}`, kp.pubKeyText);
		await seedProductChain(encFetcher, kp, "journal", "solstone-journal", {
			versions: ["1.0.22", "1.0%2e22"],
		});
		const encModel = await buildPortalModel(
			encFetcher,
			new Date("2026-06-01T00:00:00Z"),
			{ journal: ["1.0.22", "1.0%2e22"], linux: [] },
		);
		withLocale(
			"en-US",
			() => {
				const encPath = versionPath("journal", "1.0%2e22");
				const res = handle(`/de${encPath}`, encModel);
				expect(res.status).toBe(200);
				expect(res.headers["Content-Language"]).toBe("de");
				expect(res.body).toContain("1.0%2e22");

				// No-slash canonical prefix serves 200 with trailing-slash canonical.
				const deNoSlash = handle("/de", v1, v2Verified);
				expect(deNoSlash.status).toBe(200);
				expect(deNoSlash.headers["Content-Language"]).toBe("de");
				expect(deNoSlash.headers.Vary).toBeUndefined();
				expect(deNoSlash.body).toContain(
					'<link rel="canonical" href="https://trust.solstone.app/de/">',
				);

				// 301 carries approved security headers, Location, and no Vary/Content-Language/forbidden headers.
				const redir = handle("/zh-Hans/software", v1, v2Verified, {
					acceptLanguage: "de",
					search: "?k=v",
				});
				expect(redir.status).toBe(301);
				expect(redir.headers.Location).toBe("/zh-hans/software/?k=v");
				expect(redir.headers.Vary).toBeUndefined();
				expect(redir.headers["Content-Language"]).toBeUndefined();
				expect(redir.headers["Content-Security-Policy"]).toBe(
					HTML_HEADERS["Content-Security-Policy"],
				);
				expect(redir.headers["Referrer-Policy"]).toBe("no-referrer");
				assertNoForbidden(redir.headers);

				// Double-prefix, prefixed static assets, prefixed sitemap/robots 404 in prefix's locale.
				for (const bad of [
					"/de/en/",
					"/de/static/portal.css",
					"/de/sitemap.xml",
					"/de/robots.txt",
				]) {
					const r = handle(bad, v1, v2Verified);
					expect(r.status).toBe(404);
					expect(r.headers["Content-Language"]).toBe("de");
					expect(r.headers.Vary).toBeUndefined();
				}
				const enCss = handle("/en/static/portal.css", v1, v2Verified);
				expect(enCss.status).toBe(404);
				expect(enCss.headers["Content-Language"]).toBe("en");

				// Extra slashes after a valid prefix canonicalize to a single-slash route
				// and never emit a protocol-relative reset link (`href="//verify/"`).
				const dupEn = handle("/en//verify/", v1, v2Verified);
				expect(dupEn.status).toBe(200);
				expect(dupEn.body).toContain(
					'<link rel="canonical" href="https://trust.solstone.app/verify/">',
				);
				expect(footerHtml(dupEn.body)).toContain(
					'href="/verify/" hreflang="x-default"',
				);
				expect(footerHtml(dupEn.body)).not.toContain('href="//');

				const dupDe = handle("/de//software//journal/", v1, v2Verified);
				expect(dupDe.status).toBe(200);
				expect(dupDe.body).toContain(
					'<link rel="canonical" href="https://trust.solstone.app/de/software/journal/">',
				);
				expect(footerHtml(dupDe.body)).toContain(
					'href="/software/journal/" hreflang="x-default"',
				);
				expect(footerHtml(dupDe.body)).not.toContain('href="//');

				// Double leading slash, percent-encoded prefix, and unpackaged tags are bare 404s.
				for (const bareBad of ["//de/", "/%64%65/", "/pt-br/", "/en-GB/"]) {
					const r = handle(bareBad, v1, v2Verified, { acceptLanguage: "fr" });
					expect(r.status).toBe(404);
					expect(r.headers["Content-Language"]).toBe("fr");
					expect(r.headers.Vary).toBe("Accept-Language");
				}

				// Case-variant prefix redirects before degraded fail-closed check.
				const deg: PortalModelResult = {
					ok: false,
					degraded: {
						httpStatus: 503,
						marker: "degraded",
						reason: "fixture",
						neverStale: true,
					},
				};
				expect(handle("/DE/", deg).status).toBe(301);
				expect(handle("/de/", deg).status).toBe(503);
				expect(handle("/de/", deg).headers["Cache-Control"]).toBe("no-store");
				expect(handle("/de/", deg).headers["Content-Language"]).toBe("de");
				expect(handle("/de/", deg).headers.Vary).toBeUndefined();
			},
			rt,
		);
	});

	test("handleWorkerRequest forwards Accept-Language and url.search and keeps sitemap/assets unvaried", async () => {
		const rt = syntheticRuntime();
		const assets = {
			async fetch(req: Request) {
				const p = new URL(req.url).pathname;
				return new Response(`asset:${p}`, {
					status: 200,
					headers: { "Content-Type": "text/plain; charset=utf-8" },
				});
			},
		};
		await withLocale(
			"en-US",
			async () => {
				const bareDe = await handleWorkerRequest(
					new Request("https://trust.solstone.app/", {
						headers: { "Accept-Language": "de-DE,de;q=0.9" },
					}),
					{ ASSETS: assets },
					v1,
					v2Verified,
				);
				expect(bareDe.status).toBe(200);
				expect(bareDe.headers.get("Content-Language")).toBe("de");
				expect(bareDe.headers.get("Vary")).toBe("Accept-Language");
				expect(bareDe.headers.get("Set-Cookie")).toBeNull();
				expect(await bareDe.text()).toContain('<html lang="de" dir="ltr">');

				const redir = await handleWorkerRequest(
					new Request("https://trust.solstone.app/DE/software/?x=1"),
					{ ASSETS: assets },
					v1,
					v2Verified,
				);
				expect(redir.status).toBe(301);
				expect(redir.headers.get("Location")).toBe("/de/software/?x=1");
				expect(redir.headers.get("Vary")).toBeNull();
				expect(redir.headers.get("Set-Cookie")).toBeNull();

				const sitemap = await handleWorkerRequest(
					new Request("https://trust.solstone.app/sitemap.xml", {
						headers: { "Accept-Language": "de" },
					}),
					{ ASSETS: assets },
					v1,
					v2Verified,
				);
				expect(sitemap.status).toBe(200);
				expect(sitemap.headers.get("Vary")).toBeNull();
				expect(sitemap.headers.get("Content-Language")).toBeNull();
				expect(sitemap.headers.get("Set-Cookie")).toBeNull();

				const robots = await handleWorkerRequest(
					new Request("https://trust.solstone.app/robots.txt"),
					{ ASSETS: assets },
					v1,
					v2Verified,
				);
				expect(robots.status).toBe(200);
				expect(robots.headers.get("Vary")).toBeNull();
				expect(robots.headers.get("Set-Cookie")).toBeNull();

				const css = await handleWorkerRequest(
					new Request("https://trust.solstone.app/static/portal.css"),
					{ ASSETS: assets },
					v1,
					v2Verified,
				);
				expect(css.status).toBe(200);
				expect(css.headers.get("Vary")).toBeNull();
				expect(css.headers.get("Content-Language")).toBeNull();
			},
			rt,
		);
	});
});

describe("headers, canonicals, hreflang, and sitemap (single vs multi locale)", () => {
	test("single-locale bundle omits Vary, hreflang, and picker; sitemap lists only bare 200 URLs", () => {
		withLocale(
			"en-US",
			() => {
				const res = handle("/", v1, v2Verified, { acceptLanguage: "de" });
				expect(res.status).toBe(200);
				expect(res.headers["Content-Language"]).toBe("en");
				expect(res.headers.Vary).toBeUndefined();
				expect(alternateLinks(res.body)).toEqual([]);
				expect(res.body).not.toContain("lang-picker");
				expect(res.body).toContain(
					'<link rel="canonical" href="https://trust.solstone.app/">',
				);

				const xml = buildSitemap(v1, v2Verified);
				const locs = [...xml.matchAll(/<loc>(.*?)<\/loc>/g)].map(
					(m) => m[1] ?? "",
				);
				const bareCount = [...renderAll(v1, v2Verified).entries()].filter(
					([p, r]) => p !== STYLESHEET_PATH && r.status === 200,
				).length;
				expect(bareCount).toBeGreaterThan(0);
				expect(locs.length).toBe(bareCount);
				expect(locs).toEqual([...locs].sort());
				expect(locs.some((u) => u.includes("/en/"))).toBe(false);
				expect(locs.some((u) => u.includes("/de/"))).toBe(false);
			},
			SINGLE_RUNTIME,
		);
	});

	test("multi-locale bundle enforces Option II canonicals, reciprocal hreflang, and sitemap expansion", () => {
		const rt = syntheticRuntime();
		withLocale(
			"en-US",
			() => {
				const bareEn = handle("/verify/", v1, v2Verified);
				expect(bareEn.headers["Content-Language"]).toBe("en");
				expect(bareEn.headers.Vary).toBe("Accept-Language");
				expect(bareEn.body).toContain(
					'<link rel="canonical" href="https://trust.solstone.app/verify/">',
				);
				const alts = alternateLinks(bareEn.body);
				expect(alts.length).toBe(ALL_TEN.length + 1);
				expect(alts).toContainEqual({
					hreflang: "x-default",
					href: "https://trust.solstone.app/verify/",
				});
				expect(alts).toContainEqual({
					hreflang: "en",
					href: "https://trust.solstone.app/verify/",
				});
				expect(alts).toContainEqual({
					hreflang: "es",
					href: "https://trust.solstone.app/es-419/verify/",
				});
				expect(alts).toContainEqual({
					hreflang: "zh-Hans",
					href: "https://trust.solstone.app/zh-hans/verify/",
				});
				expect(alts.some((a) => a.hreflang === "es-419")).toBe(false);
				expect(alts.some((a) => a.hreflang === "zh")).toBe(false);
				expect(alts.some((a) => a.href.includes("/en/"))).toBe(false);

				// Bare negotiated German canonicalizes to /de/verify/ and keeps full hreflang.
				const bareDe = handle("/verify/", v1, v2Verified, {
					acceptLanguage: "de",
				});
				expect(bareDe.headers["Content-Language"]).toBe("de");
				expect(bareDe.headers.Vary).toBe("Accept-Language");
				expect(bareDe.body).toContain(
					'<link rel="canonical" href="https://trust.solstone.app/de/verify/">',
				);
				expect(alternateLinks(bareDe.body)).toEqual(alts);

				// Explicit /en/ escape hatch canonicalizes to bare, omits hreflang and Vary.
				const expEn = handle("/en/verify/", v1, v2Verified, {
					acceptLanguage: "de",
				});
				expect(expEn.headers["Content-Language"]).toBe("en");
				expect(expEn.headers.Vary).toBeUndefined();
				expect(expEn.body).toContain(
					'<link rel="canonical" href="https://trust.solstone.app/verify/">',
				);
				expect(alternateLinks(expEn.body)).toEqual([]);

				// Explicit /de/ self-canonicalizes with reciprocal hreflang and no Vary.
				const expDe = handle("/de/verify/", v1, v2Verified, {
					acceptLanguage: "en",
				});
				expect(expDe.headers["Content-Language"]).toBe("de");
				expect(expDe.headers.Vary).toBeUndefined();
				expect(expDe.body).toContain(
					'<link rel="canonical" href="https://trust.solstone.app/de/verify/">',
				);
				expect(alternateLinks(expDe.body)).toEqual(alts);

				// Non-200 pages never emit hreflang; bare 404 keeps bare canonical.
				const bare404 = handle("/nope/", v1, v2Verified, {
					acceptLanguage: "de",
				});
				expect(bare404.status).toBe(404);
				expect(bare404.headers["Content-Language"]).toBe("de");
				expect(bare404.headers.Vary).toBe("Accept-Language");
				expect(alternateLinks(bare404.body)).toEqual([]);
				expect(bare404.body).toContain(
					'<link rel="canonical" href="https://trust.solstone.app/nope/">',
				);

				const expEn404 = handle("/en/nope/", v1, v2Verified);
				expect(expEn404.body).toContain(
					'<link rel="canonical" href="https://trust.solstone.app/nope/">',
				);
				expect(alternateLinks(expEn404.body)).toEqual([]);

				const expDe404 = handle("/de/nope/", v1, v2Verified);
				expect(expDe404.body).toContain(
					'<link rel="canonical" href="https://trust.solstone.app/de/nope/">',
				);
				expect(alternateLinks(expDe404.body)).toEqual([]);

				const bareCol = handle("/", v1Collided, v2Verified, {
					acceptLanguage: "th",
				});
				expect(bareCol.status).toBe(500);
				expect(bareCol.headers["Cache-Control"]).toBe("no-store");
				expect(bareCol.headers["Content-Language"]).toBe("th");
				expect(bareCol.headers.Vary).toBe("Accept-Language");
				expect(alternateLinks(bareCol.body)).toEqual([]);

				// Sitemap includes bare + 9 non-English 200 URLs, excludes /en/ and CSS.
				const xml = buildSitemap(v1, v2Verified);
				const locs = [...xml.matchAll(/<loc>(.*?)<\/loc>/g)].map(
					(m) => m[1] ?? "",
				);
				const bareCount = [...renderAll(v1, v2Verified).entries()].filter(
					([p, r]) => p !== STYLESHEET_PATH && r.status === 200,
				).length;
				expect(bareCount).toBeGreaterThan(0);
				expect(locs.length).toBe(bareCount * ALL_TEN.length);
				expect(locs).toEqual([...locs].sort());
				expect(locs).toContain("https://trust.solstone.app/");
				expect(locs).toContain("https://trust.solstone.app/de/");
				expect(locs).toContain("https://trust.solstone.app/es-419/verify/");
				expect(locs).toContain("https://trust.solstone.app/zh-hans/keys/");
				expect(locs.some((u) => u.includes("/en/"))).toBe(false);
				expect(locs.some((u) => u.includes(STYLESHEET_PATH))).toBe(false);
			},
			rt,
		);
	});
});

describe("link propagation, html dir/escaping, and footer picker", () => {
	test("internal non-picker links stay bare on bare responses and carry /<slug> on explicit responses across every route class", () => {
		const rt = syntheticRuntime();
		const degraded: PortalModelResult = {
			ok: false,
			degraded: {
				httpStatus: 503,
				marker: "degraded",
				reason: "fixture",
				neverStale: true,
			},
		};
		const cases: {
			path: string;
			model: PortalModelResult;
			v2: V2Model;
		}[] = [
			{ path: "/", model: v1, v2: v2Verified },
			{ path: "/software/", model: v1, v2: v2Verified },
			{ path: "/software/journal/", model: v1, v2: v2WithGap },
			{ path: "/software/linux/", model: v1, v2: v2Verified },
			{ path: "/software/windows/", model: v1, v2: v2Verified },
			{ path: "/software/journal/1.0.22/", model: v1, v2: v2Verified },
			{ path: "/software/journal/2.0.0/", model: v1, v2: v2Verified },
			{ path: "/software/linux/0.0.1/", model: v1WithFailure, v2: v2Verified },
			{ path: "/verify/", model: v1, v2: v2Verified },
			{ path: "/keys/", model: v1, v2: v2Verified },
			{ path: "/about/", model: v1, v2: v2Verified },
			{ path: "/nope-generic/", model: v1, v2: v2Verified },
			{ path: "/software/journal/9.9.9/", model: v1, v2: v2Verified },
			{ path: "/", model: degraded, v2: v2Verified },
			{ path: "/", model: v1Collided, v2: v2Verified },
		];
		withLocale(
			"en-US",
			() => {
				for (const c of cases) {
					const bare = handle(c.path, c.model, c.v2, {
						acceptLanguage: "es-ES",
					});
					const bareHrefs = collectHrefs(stripPicker(bare.body));
					for (const h of bareHrefs) {
						if (h.startsWith("/")) {
							expect(h.startsWith("/es-419/")).toBe(false);
						}
					}

					const exp = handle(`/es-419${c.path}`, c.model, c.v2);
					const expHrefs = collectHrefs(stripPicker(exp.body));
					let sawPrefixed = false;
					for (const h of expHrefs) {
						if (!h.startsWith("/")) continue;
						if (h.startsWith("/static/")) {
							expect(h.startsWith("/es-419/static/")).toBe(false);
							continue;
						}
						expect(h.startsWith("/es-419/")).toBe(true);
						sawPrefixed = true;
					}
					expect(sawPrefixed).toBe(true);
					expect(foreignActiveResources(exp.body)).toEqual([]);
				}
			},
			rt,
		);
	});

	test("footer picker structure, closed state vs open details.tech, reset link, aria-current, and non-200 safety", () => {
		const rt = syntheticRuntime();
		withLocale(
			"en-US",
			() => {
				const bareDe = handle("/keys/", v1, v2Verified, {
					acceptLanguage: "de",
				});
				expect(bareDe.body).not.toContain("<script");
				expect(bareDe.body).toContain('<details class="lang-picker">');
				expect(bareDe.body).not.toContain('<details class="lang-picker" open');
				const techDetails =
					bareDe.body.match(/<details\b[^>]*class="tech"[^>]*>/gi) ?? [];
				expect(techDetails.length).toBeGreaterThan(0);
				for (const tag of techDetails) expect(tag).toContain("open");

				// Single aria-current="page" invariant preserved; active language uses aria-current="true".
				expect((bareDe.body.match(/aria-current="page"/g) ?? []).length).toBe(
					1,
				);
				const bareFooter = footerHtml(bareDe.body);
				expect(bareFooter).not.toContain('hreflang="x-default"');
				expect(bareFooter).toContain(
					`href="/de/keys/" lang="de" hreflang="de" aria-current="true">${localeAutonym("de")}</a>`,
				);
				for (const loc of orderedPackagedLocales(ALL_TEN)) {
					const slug = localeSlug(loc);
					expect(bareFooter).toContain(
						`href="/${slug}/keys/" lang="${htmlLang(loc)}" hreflang="${hreflangFor(loc)}"`,
					);
				}

				// Explicit route shows the bare-URL x-default reset link.
				const expTh = handle("/th/keys/", v1, v2Verified);
				const expFooter = footerHtml(expTh.body);
				expect(expFooter).toContain('href="/keys/" hreflang="x-default"');
				expect(expFooter).toContain(
					`href="/th/keys/" lang="th" hreflang="th" aria-current="true">${localeAutonym("th")}</a>`,
				);
				expect((expTh.body.match(/aria-current="page"/g) ?? []).length).toBe(1);

				// 404 never echoes attempted path into footer picker links.
				const missing = handle("/de/secret-probe-path/", v1, v2Verified);
				expect(footerHtml(missing.body)).not.toContain("secret-probe-path");
				expect(footerHtml(missing.body)).toContain(
					'href="/" hreflang="x-default"',
				);
				expect(footerHtml(missing.body)).toContain('href="/en/"');

				// Degraded pages remain identical modulo canonical under explicit prefixes.
				const deg: PortalModelResult = {
					ok: false,
					degraded: {
						httpStatus: 503,
						marker: "degraded",
						reason: "fixture",
						neverStale: true,
					},
				};
				const degHome = handle("/de/", deg, v2Verified);
				const degProd = handle("/de/software/journal/", deg, v2Verified);
				expect(withoutCanonical(degHome.body)).toBe(
					withoutCanonical(degProd.body),
				);
			},
			rt,
		);
	});

	test("emits dir=rtl for RTL locales and HTML-escapes translated aria-label attributes", () => {
		const rt = syntheticRuntime(["en-US", "ar"], (loc, id, base) => {
			if (loc !== "ar") return base;
			if (
				id === "trust.page.mainnavigation" ||
				id === "trust.page.footer" ||
				id === "trust.page.breadcrumb" ||
				id === "trust.picker.label"
			) {
				return `nav "quoted" <tag> & label`;
			}
			return base;
		});
		const res = withLocale(
			"en-US",
			() => handle("/ar/verify/", v1, v2Verified),
			rt,
		);
		expect(res.status).toBe(200);
		expect(res.body).toContain('<html lang="ar" dir="rtl">');
		expect(res.body).toContain(
			'aria-label="nav &quot;quoted&quot; &lt;tag&gt; &amp; label"',
		);
		expect(res.body).not.toContain('aria-label="nav "quoted"');
	});
});

if (PACKAGED_LOCALES.length > 1) {
	describe("compiled multi-locale bundle integration", () => {
		test("real compiled catalogs render distinct non-English text and verified v2 state", () => {
			const enHome = handle("/", v1, v2Verified);
			const deHome = handle("/", v1, v2Verified, { acceptLanguage: "de" });
			const esHome = handle("/", v1, v2Verified, { acceptLanguage: "es-ES" });
			const thHome = handle("/th/", v1, v2Verified);
			const zhTwHome = handle("/", v1, v2Verified, {
				acceptLanguage: "zh-TW,zh;q=0.9,en-US;q=0.8",
			});
			expect(enHome.headers["Content-Language"]).toBe("en");
			expect(deHome.headers["Content-Language"]).toBe("de");
			expect(esHome.headers["Content-Language"]).toBe("es-419");
			expect(thHome.headers["Content-Language"]).toBe("th");
			expect(thHome.headers.Vary).toBeUndefined();
			expect(zhTwHome.headers["Content-Language"]).toBe("en");
			expect(deHome.body).not.toBe(enHome.body);
			expect(esHome.body).not.toBe(enHome.body);
			expect(thHome.body).not.toBe(enHome.body);
			// Witness labels on /de/keys/ resolve in German, not baked English.
			const enKeys = handle("/en/keys/", v1, v2Verified);
			const deKeys = handle("/de/keys/", v1, v2Verified);
			expect(deKeys.body).not.toContain(
				"the pinned root in the public verifier repository",
			);
			expect(enKeys.body).toContain(
				"the pinned root in the public verifier repository",
			);
			// Hindi product title uses compiled catalog template.
			const hiProd = handle("/hi/software/journal/", v1, v2Verified);
			expect(hiProd.status).toBe(200);
			expect(hiProd.headers["Content-Language"]).toBe("hi");
		});
	});
}
