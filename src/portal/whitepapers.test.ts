// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import { beforeAll, describe, expect, test } from "bun:test";
import { createHash } from "node:crypto";
import { readFileSync, readdirSync } from "node:fs";
import { render } from "../../i18n/generated/esm/transparency/api.mjs";
import {
	PACKAGED_LOCALES,
	SOURCE_LOCALE,
	localeSlug,
	withLocale,
} from "../../i18n/lookup";
import { buildPortalModel } from "../legacy/adapter";
import {
	FakeFetcher,
	TEST_KEY_FILENAME,
	generateThrowawayKeypair,
	seedProductChain,
} from "../legacy/test-helpers";
import type { PortalModelResult } from "../legacy/types";
import { collectHrefs, handle } from "./handle";
import { buildSitemap } from "./sitemap";
import {
	WHITEPAPER_PATH,
	WHITEPAPER_VERSIONS,
	localDay,
	whitepaperVersionPath,
} from "./whitepapers";

const PUBLIC = `${import.meta.dir}/../../public`;
const sha256 = (path: string) =>
	createHash("sha256")
		.update(readFileSync(`${PUBLIC}${path}`))
		.digest("hex");

let model: PortalModelResult;

beforeAll(async () => {
	const kp = await generateThrowawayKeypair();
	const fetcher = new FakeFetcher();
	fetcher.setText(`releases/keys/${TEST_KEY_FILENAME}`, kp.pubKeyText);
	await seedProductChain(fetcher, kp, "journal", "solstone-journal");
	await seedProductChain(fetcher, kp, "linux", "solstone-linux");
	model = await buildPortalModel(fetcher, new Date("2026-06-01T00:00:00Z"));
});

describe("the whitepaper files", () => {
	test("every listed version ships at its own address with the listed sha256", () => {
		for (const { version, sha256: listed } of WHITEPAPER_VERSIONS) {
			expect({
				version,
				sha256: sha256(whitepaperVersionPath(version)),
			}).toEqual({ version, sha256: listed });
		}
	});

	test("the unversioned address serves the first listed version", () => {
		expect(sha256(WHITEPAPER_PATH)).toBe(WHITEPAPER_VERSIONS[0].sha256);
	});

	test("no whitepaper file ships that the page does not list", () => {
		const shipped = readdirSync(`${PUBLIC}/static`)
			.filter((name) => name.startsWith("confidential-processing-whitepaper"))
			.map((name) => `/static/${name}`)
			.sort();
		const listed = [
			WHITEPAPER_PATH,
			...WHITEPAPER_VERSIONS.map((v) => whitepaperVersionPath(v.version)),
		].sort();
		expect(shipped).toEqual(listed);
	});
});

describe("/whitepapers/", () => {
	test("each version has one row in list order, and only the first is current", () => {
		const page = handle("/whitepapers/", model);
		expect(page.status).toBe(200);
		const rows = page.body.match(/<tbody>[\s\S]*?<\/tbody>/g) ?? [];
		expect(rows.length).toBe(WHITEPAPER_VERSIONS.length);
		WHITEPAPER_VERSIONS.forEach((paper, i) => {
			const row = rows[i] ?? "";
			expect(row).toContain(`href="${whitepaperVersionPath(paper.version)}"`);
			expect(row).toContain(`datetime="${paper.describes}"`);
			expect(row).toContain(`datetime="${paper.published}"`);
			expect(row).toContain(paper.sha256);
			expect(row.includes("(current)")).toBe(i === 0);
		});
	});

	test("in every shipped language the PDF links keep their addresses and the paper keeps its title", () => {
		const links = [
			WHITEPAPER_PATH,
			...WHITEPAPER_VERSIONS.map((v) => whitepaperVersionPath(v.version)),
		];
		for (const locale of PACKAGED_LOCALES) {
			const page = handle(`/${localeSlug(locale)}/whitepapers/`, model);
			expect(page.status).toBe(200);
			expect(
				collectHrefs(page.body).filter((href) => href.endsWith(".pdf")),
			).toEqual(links);
			expect(page.body).toContain(
				'lang="en">confidential processing in solstone: how your journal checks the service before it sends</h2>',
			);
		}
	});

	test("home links it in the reader's language, directly under the paper", () => {
		for (const [path, target] of [
			["/", "/whitepapers/"],
			["/de/", "/de/whitepapers/"],
		] as const) {
			const hrefs = collectHrefs(handle(path, model).body);
			expect(hrefs[hrefs.indexOf(WHITEPAPER_PATH) + 1]).toBe(target);
		}
	});

	test("the sitemap lists it once bare and once per other shipped language", () => {
		const locs = [...buildSitemap(model).matchAll(/<loc>(.*?)<\/loc>/g)]
			.map((m) => m[1] ?? "")
			.filter((loc) => loc.endsWith("/whitepapers/"));
		const expected = PACKAGED_LOCALES.map((locale) =>
			locale === SOURCE_LOCALE
				? "https://trust.solstone.app/whitepapers/"
				: `https://trust.solstone.app/${localeSlug(locale)}/whitepapers/`,
		);
		expect(locs.sort()).toEqual(expected.sort());
	});
});

describe("localDay", () => {
	test("English matches the date style the paper prints", () => {
		expect(localDay("2026-12-02")).toBe("2 december 2026");
	});

	test("every shipped language shows the Gregorian year in Latin digits", () => {
		for (const locale of PACKAGED_LOCALES) {
			const text = withLocale(locale, () => localDay("2026-12-02"));
			expect(text).toContain("2026");
			expect(text.replace(/[0-9]/g, "")).not.toMatch(/\p{Nd}/u);
		}
	});

	test("a language the runtime has no date data for gets the plain day, not English", () => {
		const packaged = [SOURCE_LOCALE, "tlh"];
		expect(Intl.DateTimeFormat.supportedLocalesOf("tlh")).toEqual([]);
		expect(
			withLocale("tlh", () => localDay("2026-12-02"), { packaged, render }),
		).toBe("2026-12-02");
	});

	test("a day that is not a date is an error, not a blank cell", () => {
		expect(() => localDay("2026-13-02")).toThrow(RangeError);
	});
});
