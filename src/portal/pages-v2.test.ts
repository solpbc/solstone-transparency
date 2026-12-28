// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

/**
 * The portal's v2 register view, rendered against synthetic v2 models built
 * by the real builder over the in-memory fixture, in every state the
 * claim-ceiling spec names: absent (today's pages, byte-identical), (a) root
 * and legacy binding with no release record, (b) a release record, and the
 * verifier's own report when the repository did not verify or had expired.
 *
 * Two things are asserted page by page rather than trusted from the copy
 * file: the v2 claim ceiling's forbidden reader-facing words never appear in
 * new copy, and the Wave 1 structural guarantees (four separate axes, no
 * composite verdict, zero script, no foreign hrefs, every internal href
 * resolving) still hold with a v2 model present.
 */

import { beforeAll, describe, expect, test } from "bun:test";
import { buildPortalModel } from "../legacy/adapter";
import {
	homePublicationDeclaration,
	keysRoleStatement,
	verifyMethodIntro,
	windowsAbsenceExplainer,
} from "../legacy/copy";
import {
	FakeFetcher,
	TEST_KEY_FILENAME,
	generateThrowawayKeypair,
	seedProductChain,
} from "../legacy/test-helpers";
import type { PortalModelResult } from "../legacy/types";
import { buildV2Model } from "../v2view/build";
import {
	appsSeparateLine,
	axisPublicationA,
	axisPublicationB,
	homePublicationDeclarationA,
	homePublicationDeclarationAUnbound,
	homePublicationDeclarationUnverified,
	keysV1Status,
	verifyMethodIntroV2,
	versionRecordClaimsLead,
	windowsAbsenceExplainerStateA,
} from "../v2view/copy";
import {
	type FixtureRelease,
	buildFixture,
	fixtureFetcher,
	fixtureMigrationFetcher,
	flipLastByte,
} from "../v2view/fixture.test-support";
import { ABSENT_NO_PIN, type V2Model } from "../v2view/types";
import { trustedText } from "./escape";
import {
	collectInternalHrefs,
	foreignHrefs,
	handle,
	renderAll,
} from "./handle";
import { renderV2Version } from "./pages";
import {
	kindDeclaration,
	kindSigned,
	kindVerifier,
	verifyReleaseRecordCommand,
} from "./vocab";

const NOW = new Date("2026-09-08T12:00:00.000Z");
const BUILD_AT = new Date("2026-09-07T12:00:00.000Z");
const BASE = {
	metadataBase: "https://transparency.solstone.app/staging/v2/metadata",
	targetsBase: "https://transparency.solstone.app/staging/v2/targets",
};

let v1: PortalModelResult;
let stateA: V2Model;
let stateB: V2Model;
let expired: V2Model;
let tampered: V2Model;

async function v2For(
	releases: FixtureRelease[],
	extra: Partial<Parameters<typeof buildV2Model>[0]> = {},
): Promise<V2Model> {
	const fixture = await buildFixture({ buildAt: BUILD_AT, releases });
	return buildV2Model({
		...BASE,
		rootBytes: fixture.rootBytes,
		now: NOW,
		fetcher: fixtureFetcher(fixture.files),
		migrationFetcher: fixtureMigrationFetcher(fixture.legacyObjects),
		...extra,
	});
}

beforeAll(async () => {
	const kp = await generateThrowawayKeypair();
	const fetcher = new FakeFetcher();
	fetcher.setText(`releases/keys/${TEST_KEY_FILENAME}`, kp.pubKeyText);
	await seedProductChain(fetcher, kp, "journal", "solstone-journal");
	await seedProductChain(fetcher, kp, "linux", "solstone-linux");
	v1 = await buildPortalModel(fetcher, new Date("2026-06-01T00:00:00Z"));
	if (!v1.ok) throw new Error("expected the v1 model to build");
	stateA = await v2For([]);
	stateB = await v2For([{ product: "solstone-journal", version: "2.0.0" }]);
	const expiredFixture = await buildFixture({
		buildAt: new Date("2026-08-01T00:00:00.000Z"),
		releases: [{ product: "solstone-journal", version: "2.0.0" }],
	});
	expired = await buildV2Model({
		...BASE,
		rootBytes: expiredFixture.rootBytes,
		now: NOW,
		fetcher: fixtureFetcher(expiredFixture.files),
	});
	const tamperedFixture = await buildFixture({
		buildAt: BUILD_AT,
		releases: [{ product: "solstone-journal", version: "2.0.0" }],
	});
	tampered = await buildV2Model({
		...BASE,
		rootBytes: tamperedFixture.rootBytes,
		now: NOW,
		fetcher: fixtureFetcher(tamperedFixture.files, {
			tamper: {
				path: "software/solstone-journal/2.0.0/release-record.json",
				mutate: flipLastByte,
			},
		}),
	});
});

function text(html: string): string {
	return html
		.replace(/<[^>]+>/g, " ")
		.replace(/&#39;/g, "'")
		.replace(/&quot;/g, '"')
		.replace(/&amp;/g, "&")
		.replace(/\s+/g, " ");
}

/** Reader-facing words the v2 ceiling forbids, as patterns over page text. Allowed contexts are excluded by the pattern itself. */
const FORBIDDEN: readonly RegExp[] = [
	/\bverified release\b/i,
	/\bsecure\b/i,
	/tamper-proof/i,
	/irrevocable/i,
	/\bpermanent\b/i,
	/\bcurrent until\b/i,
	/\blatest release\b/i,
	/\bresumed\b/i,
	/independently (witnessed|verified)/i,
	/\b(superseded|retired|archived) (chain|register)\b/i,
	/\bceremony\b/i,
	/\bproduction\b/i,
	/\breactivation\b/i,
	/\bpaused\b/i,
	/\bnever (been )?released\b(?! *\.)/i,
	/trust score/i,
	/all verified/i,
];

function assertCeiling(pages: Map<string, { body: string }>): void {
	for (const [path, res] of pages) {
		if (path === "/about/") continue; // the byte-for-byte v1 ABOUT.txt object, out of scope by the Wave 1 spec
		if (path === "/static/portal.css") continue;
		const t = text(res.body);
		for (const pattern of FORBIDDEN) {
			const m = pattern.exec(t);
			if (
				m !== null &&
				!/not evidence that .* was never released/.test(
					t.slice(Math.max(0, m.index - 80), m.index + 40),
				)
			) {
				throw new Error(
					`${path}: forbidden "${m[0]}" near …${t.slice(Math.max(0, m.index - 80), m.index + 60)}…`,
				);
			}
		}
	}
}

describe("absent: no pinned root", () => {
	test("renderAll with the absent model is identical to renderAll with no v2 argument", () => {
		const a = renderAll(v1);
		const b = renderAll(v1, ABSENT_NO_PIN);
		expect(a.size).toBe(b.size);
		for (const [path, res] of a) expect(b.get(path)?.body).toBe(res.body);
		expect(a.get("/")?.body).toContain(
			trustedText(homePublicationDeclaration()),
		);
		expect(a.get("/keys/")?.body).toContain(trustedText(keysRoleStatement()));
		expect(a.get("/")?.body).not.toContain("v2");
	});
});

describe("state (a): root and legacy binding, no release record", () => {
	test("home carries the one permitted declaration, the legacy binding, and no release", () => {
		const body = handle("/", v1, stateA).body;
		// The synthetic manifest binds one made-up product, so the "whole register" declaration must NOT render; the scoped one does.
		expect(body).not.toContain(trustedText(homePublicationDeclarationA()));
		expect(body).toContain(
			"bound the v1 release records of legacy-corpus into it",
		);
		expect(body).toContain(
			"the rest of the v1 release records are not yet bound",
		);
		expect(body).not.toContain(trustedText(homePublicationDeclaration()));
		expect(body).toContain("bound into the v2 root by signed manifests");
		expect(body).toContain(trustedText(axisPublicationA()));
		expect(body).toContain("v1 chain closed at");
		expect(text(body)).not.toMatch(/\bpaused\b/);
	});

	test("product pages read the closed v1 chain, keep four axes, and show no v2 records section", () => {
		const body = handle("/software/journal/", v1, stateA).body;
		expect(body).toContain("closed at");
		expect(body).toContain("v1 release timeline (closed chain)");
		expect(body).toContain(trustedText(axisPublicationA()));
		expect(body).not.toContain("v2 release records");
		expect(body).toContain("evidence freshness");
		expect(body).toContain("rebuild");
	});

	test("windows renders the decided closed-fact framing once a root is known, and today's framing when none is", () => {
		const body = handle("/software/windows/", v1, stateA).body;
		expect(body).toContain(trustedText(windowsAbsenceExplainerStateA()));
		expect(body).toContain(
			"recorded no release of solstone for windows and is closed",
		);
		expect(body).not.toContain(trustedText(windowsAbsenceExplainer()));
		expect(handle("/software/windows/", v1, ABSENT_NO_PIN).body).toContain(
			trustedText(windowsAbsenceExplainer()),
		);
	});

	test("/keys/ shows the v2 root: version, every key id, the threshold, both witness lines, and re-reads the v1 key as v1-only", () => {
		if (stateA.state !== "verified") throw new Error("expected verified");
		const body = handle("/keys/", v1, stateA).body;
		expect(body).toContain("the v2 signing root");
		const n = stateA.root.keyids.length;
		expect(body).toContain(`${stateA.root.threshold} of ${n}`);
		expect(body).toContain(
			n === 1
				? "one key id, which signs alone"
				: `${n} key ids, of which ${stateA.root.threshold} must sign`,
		);
		// Exactly two witness locations; no social location anywhere on the page.
		expect(stateA.root.witnesses.length).toBe(2);
		expect(body).not.toContain("bsky.app");
		expect(body).not.toContain("Bluesky");
		expect(body).toContain("github.com/solpbc/solstone-transparency");
		for (const keyid of stateA.root.keyids) expect(body).toContain(keyid);
		expect(body).toContain(trustedText(stateA.root.keyidLine));
		expect(body).toContain(trustedText(stateA.root.digestLine));
		expect(body).toContain(trustedText(keysV1Status()));
		expect(body).not.toContain("<td>active</td>");
		expect(body).toContain("https://solpbc.org/transparency/tuf-root.txt");
		// A third-party witness location is named, never linked.
		expect(body).not.toContain('href="https://github.com');
		expect(foreignHrefs(body)).toEqual([]);
	});

	test("/verify/ carries three methods, keeps the v1 safety sentence verbatim, and no longer promises a command to come", () => {
		if (stateA.state !== "verified") throw new Error("expected verified");
		const body = handle("/verify/", v1, stateA).body;
		expect(body).toContain(trustedText(verifyMethodIntro()));
		expect(body).toContain(trustedText(verifyMethodIntroV2()));
		expect(body).toContain("minisign -Vm ledger-entry.json");
		expect(body).toContain(
			`verify-v2 --root tuf-root.json --metadata-base ${stateA.metadataBase}`,
		);
		expect(body).toContain('<h2 id="v3">');
		expect(body).toContain(
			`verify-release --root tuf-root.json --product PRODUCT --version VERSION --metadata-base ${stateA.metadataBase}`,
		);
		expect(body).not.toContain("when it ships");
		// The pin check is the two-half form: version-scoped digest line, then no higher version.
		expect(body).toContain("no higher version line");
		expect(body).not.toContain("its two fingerprint lines");
	});

	test("every page passes the v2 ceiling word check", () => {
		assertCeiling(renderAll(v1, stateA));
	});

	test("a legacy binding that did not verify → the unbound state-(a) declaration, no binding claim, no empty token", async () => {
		const model = await v2For([], {
			migrationFetcher: fixtureMigrationFetcher(new Map()),
		});
		if (model.state !== "verified") throw new Error("expected verified");
		expect(model.legacy.state).toBe("not-verified");
		const body = handle("/", v1, model).body;
		expect(body).toContain(trustedText(homePublicationDeclarationAUnbound()));
		expect(body).not.toContain("bound the v1 release records");
		expect(body).not.toContain("for  into");
		expect(body).toContain(
			"a manifest binding the v1 release records into the v2 root did not verify",
		);
		expect(text(body)).not.toMatch(/unavailable:|retrieval-failed/);
	});
});

describe("state (b): a release record", () => {
	test("the filled command shell-quotes hostile record coordinates", () => {
		const command = verifyReleaseRecordCommand(
			BASE.metadataBase,
			BASE.targetsBase,
			"journal; printf PWNED",
			"2.0.0 ' $(touch /tmp/x)",
		);
		expect(command).toContain("--product 'journal; printf PWNED'");
		expect(command).toContain("--version '2.0.0 '\"'\"' $(touch /tmp/x)'");
	});

	test("home declares the first record; the journal row shows the latest recorded v2 release", () => {
		const body = handle("/", v1, stateB).body;
		expect(body).toContain("the first is the journal 2.0.0");
		expect(body).toContain("newest recorded release 2.0.0");
		expect(body).toContain(trustedText(axisPublicationB()));
		expect(body).toContain("v1 chain closed at"); // linux, no v2 record
	});

	test("the journal page carries the v2 record axes, the v1→v2 gap note, and the closed v1 timeline", () => {
		const body = handle("/software/journal/", v1, stateB).body;
		expect(body).toContain("v2 release records");
		expect(body).toContain("asserted until");
		expect(body).not.toContain("current until");
		expect(body).toContain("the register moves from the v1 tip");
		expect(body).toContain("v1 release timeline (closed chain)");
		expect(body).toContain('href="/software/journal/2.0.0/"');
	});

	test("the v2 record page: four axes, the record's own claims verbatim, every evidence link, technical fields", () => {
		if (stateB.state !== "verified") throw new Error("expected verified");
		const res = handle("/software/journal/2.0.0/", v1, stateB);
		expect(res.status).toBe(200);
		const body = res.body;
		const record = stateB.software[0];
		if (record?.kind !== "release") throw new Error("expected release");
		expect(body).toContain("v2 record");
		expect(body).toContain("asserted until");
		expect(body).toContain(kindSigned());
		expect(body).toContain(kindVerifier());
		expect(body).toContain(kindDeclaration());
		expect(body).toContain(trustedText(versionRecordClaimsLead()));
		expect(body).toContain(
			"that builds shipped through app stores are these bytes",
		);
		expect(body).toContain("release record");
		expect(body).toContain("authorization policy");
		expect(body).toContain("signing key set");
		expect(body).toContain("pinned root");
		expect(body).toContain("freshness assertion");
		expect(body).toContain(
			"software/solstone-journal/2.0.0/release-record.json",
		);
		expect(body).toContain("verify this record yourself");
		expect(body).toContain(
			`verify-release --root tuf-root.json --product ${record.product} --version ${record.version} --metadata-base ${stateB.metadataBase} --targets-base ${stateB.targetsBase}`,
		);
		expect(body).not.toContain("--product PRODUCT --version VERSION");
		expect(body).toContain('href="/verify/#v3"');
		for (const k of record.signerKeyids) expect(body).toContain(k);
		// The link is whichever name the client actually fetched: the logical
		// path today, the hash-prefixed name once consistent-snapshot target
		// naming lands in the client; both end in the record's filename.
		if (record.recordLink.status !== "linked")
			throw new Error("expected a linked record");
		expect(
			record.recordLink.link.url.startsWith(
				"https://transparency.solstone.app/staging/v2/targets/software/solstone-journal/2.0.0/",
			),
		).toBe(true);
		expect(record.recordLink.link.url.endsWith("release-record.json")).toBe(
			true,
		);
		expect(body).toContain(record.recordLink.link.url);
	});

	test("only the exact canonical Journal artifact directory is clickable", async () => {
		const canonical =
			"https://updates.solstone.app/solstone-journal/release/2.0.0/solstone-journal-2.0.0-linux-x86_64.tar.gz";
		const wrongVersion = canonical.replace("/2.0.0/", "/2.0.1/");
		const model = await v2For([
			{
				product: "journal",
				version: "2.0.0",
				artifacts: [
					{ url: canonical, length: 1, sha256: "a".repeat(64) },
					{ url: wrongVersion, length: 2, sha256: "b".repeat(64) },
				],
			},
		]);
		const body = handle("/software/journal/2.0.0/", v1, model).body;
		expect(body).toContain(`href="${canonical}"`);
		expect(body).not.toContain(`href="${wrongVersion}"`);
	});

	test("Windows coverage on a version page comes only from the record's own descriptors", async () => {
		const native =
			"https://updates.solstone.app/solstone-journal/release/2.0.0/solstone-journal-2.0.0-linux-x86_64.tar.gz";
		const windows = [
			"solstone-journal-2.0.0-windows-x86_64-setup.exe",
			"SolstoneJournal-2.0.0-full.nupkg",
			"solstone-journal-2.0.0-windows-x86_64.sha256",
			"solstone-journal-2.0.0-windows-x86_64.manifest.json",
			"solstone-journal-2.0.0-windows-aarch64-setup.exe",
			"SolstoneJournal-2.0.0-win-arm64-full.nupkg",
			"solstone-journal-2.0.0-windows-aarch64.sha256",
			"solstone-journal-2.0.0-windows-aarch64.manifest.json",
		].map(
			(name) =>
				`https://updates.solstone.app/solstone-journal/release/windows/${name}`,
		);
		const page = async (urls: string[]) => {
			const model = await v2For([
				{
					product: "journal",
					version: "2.0.0",
					artifacts: urls.map((url, i) => ({
						url,
						length: i + 1,
						sha256: String(i % 10).repeat(64),
					})),
				},
			]);
			return handle("/software/journal/2.0.0/", v1, model).body;
		};
		for (const signed of [
			[native],
			[native, ...windows.slice(0, 4)],
			[native, ...windows],
		]) {
			const body = await page(signed);
			if (signed.length === 1) expect(body).not.toContain("/release/windows/");
			const links = Array.from(
				body.matchAll(/href="(https:\/\/updates\.solstone\.app\/[^"]+)"/g),
				(match) => match[1],
			);
			expect(links.sort()).toEqual(signed.sort());
		}
	});

	test("the per-OS app entries carry the journal's platforms, read from its newest record's file names", async () => {
		const base = "https://updates.solstone.app/solstone-journal/release";
		const files = (version: string, names: string[]) =>
			names.map((name, i) => ({
				url: `${base}/${version}/solstone-journal-${version}-${name}`,
				length: i + 1,
				sha256: String(i % 10).repeat(64),
			}));
		const model = await v2For([
			{
				product: "journal",
				version: "2.0.0",
				artifacts: files("2.0.0", [
					"windows-x86_64-setup.exe",
					"macos-arm64.tar.gz",
				]),
			},
			{
				product: "journal",
				version: "2.0.1",
				artifacts: [
					...files("2.0.1", [
						"linux-x86_64.tar.gz",
						"install.sh",
						"windows-aarch64-setup.exe",
						"windows-aarch64.sha256",
						"windows-x86_64-unknown.exe",
						"linux-aarch64.tar.gz",
						"macos-arm64.tar.gz",
					]),
				],
			},
		]);
		const line = "mac (ARM64), windows (ARM64) and linux (x64 / ARM64)";
		const home = text(handle("/", v1, model).body);
		expect(home).toContain(line);
		expect(home).toContain(appsSeparateLine());
		// Above the rows it explains, not after them.
		expect(home.indexOf(line)).toBeLessThan(
			home.indexOf("solstone for windows ▤"),
		);
		expect(text(handle("/software/", v1, model).body)).toContain(line);
		for (const slug of ["windows", "linux"]) {
			const page = handle(`/software/${slug}/`, v1, model).body;
			expect(text(page)).toContain(line);
			expect(text(page)).toContain(
				`this page is about solstone for ${slug}, the solstone app.`,
			);
			expect(page).toContain('href="/software/journal/"');
		}
		expect(text(handle("/software/journal/", v1, model).body)).not.toContain(
			line,
		);
	});

	test("with no journal record naming a platform, no coverage line is asserted", () => {
		for (const model of [stateA, stateB]) {
			for (const path of [
				"/",
				"/software/",
				"/software/windows/",
				"/software/linux/",
			]) {
				const t = text(handle(path, v1, model).body);
				expect(t).not.toContain("names files for");
				expect(t).not.toContain(appsSeparateLine());
				expect(t).not.toContain("this page is about");
			}
		}
	});

	test("a v1 record page in the v2 era drops the pause sentence for the closed-chain one", () => {
		const body = handle("/software/journal/1.0.22/", v1, stateB).body;
		const t = text(body);
		expect(t).not.toMatch(/publication pause/);
		expect(body).toContain("v1 record");
	});

	test("sitemap lists the v2 record route; the graph from home reaches it; no foreign hrefs anywhere", () => {
		const pages = renderAll(v1, stateB);
		expect(pages.has("/software/journal/2.0.0/")).toBe(true);
		const seen = new Set<string>();
		const queue = ["/"];
		while (queue.length > 0) {
			const path = queue.pop();
			if (path === undefined || seen.has(path)) continue;
			seen.add(path);
			const page = pages.get(path) ?? handle(path, v1, stateB);
			for (const href of collectInternalHrefs(page.body, path))
				if (!seen.has(href)) queue.push(href);
		}
		expect(seen.has("/software/journal/2.0.0/")).toBe(true);
		for (const [path, res] of pages) {
			expect(res.body.includes("<script")).toBe(false);
			expect(foreignHrefs(res.body)).toEqual([]);
			for (const href of collectInternalHrefs(res.body, path)) {
				const target = pages.get(href) ?? handle(href, v1, stateB);
				expect(target.status).toBe(200);
			}
		}
	});

	test("every page passes the v2 ceiling word check", () => {
		assertCeiling(renderAll(v1, stateB));
	});
});

describe("the verifier's own report", () => {
	test("expired: home says the register did not verify and why; the expiry is its own sentence; nothing renders as a release", () => {
		expect(expired.state).toBe("unverified");
		const body = handle("/", v1, expired).body;
		expect(body).toContain(trustedText(homePublicationDeclarationUnverified()));
		expect(body).toContain("did not verify when this page was built");
		expect(body).toContain("had passed by 2026-08-08T00:00:00Z");
		expect(body).toContain(kindVerifier());
		expect(body).not.toContain("recorded release 2.0.0");
		expect(text(body)).not.toMatch(/\b(tampered|insecure|invalid)\b/);
		expect(handle("/software/journal/2.0.0/", v1, expired).status).toBe(404);
	});

	test("expired: product pages read publication as could-not-be-checked; /keys/ still shows the pinned root", () => {
		if (expired.state !== "unverified") throw new Error("expected unverified");
		const body = handle("/software/journal/", v1, expired).body;
		expect(body).toContain("v2 register not checked");
		expect(body).toContain("one of its signed validity windows had passed");
		expect(text(body)).not.toMatch(/timestamp: expired/);
		expect(handle("/", v1, expired).body).toContain("v2 register not checked");
		const keys = handle("/keys/", v1, expired).body;
		for (const keyid of expired.root.keyids) expect(keys).toContain(keyid);
	});

	test("tampered record: the repository is unverified (hash mismatch) and no page shows the release", () => {
		expect(tampered.state).toBe("unverified");
		const pages = renderAll(v1, tampered);
		for (const [, res] of pages) expect(res.body).not.toContain("2.0.0");
		expect(handle("/", v1, tampered).body).toContain(
			"a file did not match its signed description",
		);
		expect(text(handle("/", v1, tampered).body)).not.toMatch(/hash-mismatch/);
		assertCeiling(pages);
	});

	test("a record signed by an unknown key renders its failure state, not the release", async () => {
		const model = await v2For([
			{ product: "solstone-journal", version: "2.0.0" },
			{ product: "solstone-journal", version: "2.0.1", signer: "unknown" } as {
				product: string;
				version: string;
			},
		]);
		if (model.state !== "verified") throw new Error("expected verified");
		const product = handle("/software/journal/", v1, model).body;
		expect(product).toContain("the record for 2.0.1 did not verify");
		const page = handle("/software/journal/2.0.1/", v1, model);
		expect(page.status).toBe(200);
		expect(page.body).toContain("did not verify");
		expect(page.body).not.toContain("asserted until");
		expect(page.body).not.toContain("what this proves");
		// The good sibling is unaffected.
		expect(handle("/software/journal/2.0.0/", v1, model).body).toContain(
			"asserted until",
		);
	});

	test("a missing expected record renders as a gap with its basis, on the product page", async () => {
		const model = await v2For([], {
			expectations: [
				{
					product: "solstone-journal",
					version: "2.0.0",
					basis: "the release lane listing",
				},
			],
		});
		const body = handle("/software/journal/", v1, model).body;
		expect(body).toContain("expected record missing");
		expect(body).toContain(
			"a record of the journal 2.0.0 was expected (the release lane listing)",
		);
		expect(handle("/software/journal/2.0.0/", v1, model).status).toBe(404);
		assertCeiling(renderAll(v1, model));
	});
});

describe("origin app release records", () => {
	test("all four apps have distinct pages, claims, file links and absent-version controls", async () => {
		const apps = [
			["solstone-linux", "linux", "/solstone-linux/release/2.0.0/app.tar.gz"],
			["solstone-windows", "windows", "/solstone-windows/v/2.0.0/app.exe"],
			["solstone-macos", "macos", "/solstone-macos/releases/v2.0.0/app.dmg"],
			["solstone-tmux", "tmux", "/solstone-tmux/release/2.0.0/app.tar.gz"],
		] as const;
		const records = await v2For(
			apps.map(([product, , path]) => ({
				product,
				version: "2.0.0",
				artifacts: [
					{
						url: `https://updates.solstone.app${path}`,
						length: 4,
						sha256: "a".repeat(64),
					},
				],
			})),
		);
		expect(records.state).toBe("verified");
		for (const [, slug, file] of apps) {
			const product = handle(`/software/${slug}/`, v1, records);
			expect(product.status).toBe(200);
			expect(product.body).toContain(`/software/${slug}/2.0.0/`);
			const page = handle(`/software/${slug}/2.0.0/`, v1, records);
			expect(page.status).toBe(200);
			expect(page.body).toContain(`href="https://updates.solstone.app${file}"`);
			expect(page.body).toContain("what this does not prove");
			expect(handle(`/software/${slug}/99.99.99/`, v1, records).status).toBe(
				404,
			);
			for (const link of collectInternalHrefs(
				page.body,
				`/software/${slug}/2.0.0/`,
			)) {
				expect(handle(link, v1, records).status).toBe(200);
			}
		}
	});
});

test("an unchecked app register never becomes an absence assertion", () => {
	for (const slug of ["windows", "macos", "tmux"]) {
		const page = handle(`/software/${slug}/`, v1, tampered);
		expect(page.body).not.toContain("with no records");
		expect(page.body).not.toContain("no record yet");
		expect(page.body).toContain("kind-verifier");
	}
	for (const path of ["/", "/software/"]) {
		const page = handle(path, v1, tampered);
		expect(page.body).not.toContain("no records in this register");
	}
});

test("a present app record with a bad signer is shown as failed, never empty", async () => {
	const model = await v2For([
		{ product: "solstone-macos", version: "2.0.0", signer: "unknown" },
		{ product: "solstone-tmux", version: "2.0.0", signer: "unknown" },
		{ product: "solstone-windows", version: "2.0.0", signer: "unknown" },
	]);
	expect(model.state).toBe("verified");
	for (const slug of ["windows", "macos", "tmux"]) {
		const page = handle(`/software/${slug}/`, v1, model);
		expect(page.body).toContain(`/software/${slug}/2.0.0/`);
		expect(page.body).not.toContain("with no records");
		expect(page.body).not.toContain("no record yet");
		for (const index of ["/", "/software/"]) {
			expect(handle(index, v1, model).body).not.toContain(
				"no records in this register",
			);
		}
	}
});

test("solstone for tmux is retired from the listings and its records stay reachable", async () => {
	const model = await v2For([{ product: "solstone-tmux", version: "2.0.0" }]);
	for (const index of ["/", "/software/"]) {
		expect(handle(index, v1, model).body).not.toContain("/software/tmux/");
	}
	expect(handle("/software/tmux/", v1, model).status).toBe(200);
	expect(handle("/software/tmux/2.0.0/", v1, model).status).toBe(200);
});

test("app rollup uses worst-signal-wins and verifier provenance on home and software index", async () => {
	const raw = await v2For([
		{ product: "solstone-windows", version: "2.0.1", signer: "unknown" },
	]);
	if (raw.state !== "verified") throw new Error("expected verified");
	const winInvalid = raw.software.find(
		(s) => s.kind === "release" && s.slug === "windows",
	);
	if (!winInvalid || winInvalid.kind !== "release") {
		throw new Error("expected windows invalid record");
	}
	const mixed: V2Model = {
		...raw,
		software: [
			{
				...winInvalid,
				version: "2.0.0",
				verification: {
					state: "unavailable",
					reason: "unavailable: synthetic",
					reasonCode: "unavailable",
					checkedAt: "2026-09-08T12:00:00Z",
					provenance: { kind: "verifier", checkedAt: "2026-09-08T12:00:00Z" },
				},
			},
			winInvalid,
		],
	};
	for (const path of ["/", "/software/"]) {
		const body = handle(path, v1, mixed).body;
		expect(body).toContain("kind-verifier");
		expect(body).toContain("state-danger");
	}
});

test("unverified v2 register marks software cards with verifier warning rather than signed", () => {
	const body = handle("/software/", v1, expired).body;
	expect(body).toContain("kind-verifier");
	expect(body).toContain("state-warn");
	expect(body).toContain("v2 register not checked");
});

test("renderV2Version with unverified register avoids contradictory failure copy and unmapped slug skips journal link", async () => {
	const model = await v2For([
		{ product: "synth-unlisted-app", version: "0.1.0" },
	]);
	if (model.state !== "verified") throw new Error("expected verified");
	const record = model.software.find((s) => s.kind === "release");
	if (!record || record.kind !== "release") {
		throw new Error("expected unmapped release");
	}
	if (!v1.ok) throw new Error("expected v1");
	const page = renderV2Version(v1.model, expired, record, {
		barePath: "/software/synth-unlisted-app/0.1.0/",
		canonicalPath: "/software/synth-unlisted-app/0.1.0/",
		explicit: false,
		indexable: true,
		linkPrefix: "",
	});
	expect(page).toContain("kind-verifier");
	expect(page).toContain("state-warn");
	expect(page).not.toContain("the register did not verify");
	expect(page).not.toContain('href="/software/journal/"');
	expect(page).toContain("<li><span>synth-unlisted-app</span></li>");
	expect(page).not.toContain('<a href="/">synth-unlisted-app</a>');
});

test("journal with failed v2 release surfaces verifier failure on home and software index", async () => {
	const model = await v2For([
		{ product: "solstone-journal", version: "2.0.1", signer: "unknown" } as {
			product: string;
			version: string;
		},
	]);
	const home = handle("/", v1, model).body;
	const journalRow = home.match(
		/<tr><td><a href="\/software\/journal\/">[\s\S]*?<\/tr>/,
	)?.[0];
	expect(journalRow).toBeDefined();
	expect(journalRow).toContain("kind-verifier");
	expect(journalRow).toContain("state-danger");
	expect(journalRow).not.toContain("no v2 record in this register");
	const software = handle("/software/", v1, model).body;
	expect(software).toContain("kind-verifier");
	expect(software).toContain("state-danger");
	expect(software).not.toContain(
		'<span class="mono">1.0.22</span> latest recorded',
	);
});

test("v2 unverified publicationOverride uses verifier warning and v2 unavailable copy stays distinct from invalid", async () => {
	const home = handle("/", v1, expired).body;
	const journalRow = home.match(
		/<tr><td><a href="\/software\/journal\/">[\s\S]*?<\/tr>/,
	)?.[0];
	expect(journalRow).toBeDefined();
	expect(journalRow).toContain("kind-verifier");
	expect(journalRow).toContain(
		'<span class="state state-warn">v2 register not checked</span>',
	);
	expect(journalRow).not.toContain("kind-declaration");
	const raw = await v2For([
		{ product: "solstone-windows", version: "2.0.1", signer: "unknown" } as {
			product: string;
			version: string;
		},
	]);
	if (raw.state !== "verified") throw new Error("expected verified");
	const invalidRec = raw.software.find(
		(s) => s.kind === "release" && s.slug === "windows",
	);
	if (!invalidRec || invalidRec.kind !== "release") {
		throw new Error("expected windows record");
	}
	const unavailModel: V2Model = {
		...raw,
		software: [
			{
				...invalidRec,
				version: "2.0.0",
				verification: {
					state: "unavailable",
					reason: "unavailable: synthetic",
					reasonCode: "unavailable",
					checkedAt: "2026-09-08T12:00:00Z",
					provenance: { kind: "verifier", checkedAt: "2026-09-08T12:00:00Z" },
				},
			},
		],
	};
	const verPage = handle("/software/windows/2.0.0/", v1, unavailModel).body;
	expect(verPage).toContain("could not be checked");
	expect(verPage).not.toContain("did not verify");
	const absentSoftware = handle("/software/", v1, ABSENT_NO_PIN).body;
	expect(absentSoftware).not.toContain("not attempted");
});
