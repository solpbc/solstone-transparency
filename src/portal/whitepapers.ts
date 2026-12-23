// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

/**
 * The public versions of the confidential processing whitepaper. This list
 * is the only place a version is written: `/whitepapers/` renders it, and the
 * tests check every row against the PDF that ships in `public/static/`.
 */

import { SOURCE_LOCALE, currentLocale } from "../../i18n/lookup";

export interface PaperVersion {
	readonly version: string;
	/** The day whose state of the service the paper describes, `YYYY-MM-DD`. */
	readonly describes: string;
	/** The day sol pbc published it, `YYYY-MM-DD`. */
	readonly published: string;
	/** SHA-256 of the exact PDF bytes, lowercase hex. */
	readonly sha256: string;
}

type PaperVersions = readonly [PaperVersion, ...PaperVersion[]];

/** Newest first. The first row is the current version. */
export const WHITEPAPER_VERSIONS: PaperVersions = [
	{
		version: "2.2",
		describes: "2026-12-22",
		published: "2026-12-23",
		sha256: "85fd9a0340780460b0edc30c6a6b1429d1b42768dd97e466fb3fda1263de1f68",
	},
	{
		version: "2.1",
		describes: "2026-12-02",
		published: "2026-12-02",
		sha256: "b660ede79afc2f34c615950006f56fb4b9199275d53045a6f6be8d8cdc135f37",
	},
	{
		version: "2.0",
		describes: "2026-11-18",
		published: "2026-11-18",
		sha256: "1296a4fcbf1003454d759085d0068476be98582640e3355fc9372b02b83adf73",
	},
];

/** Always the current version. The paper prints this address. */
export const WHITEPAPER_PATH = "/static/confidential-processing-whitepaper.pdf";

/** One version's own address. Its bytes never change once published. */
export function whitepaperVersionPath(version: string): string {
	return `/static/confidential-processing-whitepaper-v${version}.pdf`;
}

/**
 * A `YYYY-MM-DD` day in the reader's language. Every language uses the
 * Gregorian calendar and Latin digits, so a date here can be matched to the
 * one printed in the paper. The Workers runtime has no date data for some
 * languages, Burmese among them, and would silently print US English, so
 * those get the `YYYY-MM-DD` day itself.
 */
export function localDay(day: string): string {
	const locale = currentLocale();
	const english = locale === SOURCE_LOCALE;
	if (Intl.DateTimeFormat.supportedLocalesOf(locale).length === 0) return day;
	const text = new Intl.DateTimeFormat(english ? "en-GB" : locale, {
		dateStyle: "long",
		calendar: "gregory",
		numberingSystem: "latn",
		timeZone: "UTC",
	}).format(new Date(`${day}T00:00:00Z`));
	return english ? text.toLowerCase() : text;
}
