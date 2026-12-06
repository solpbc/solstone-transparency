// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import { describe, expect, test } from "bun:test";
import { resolveLocale } from "../i18n/lookup";

const ALL_TEN = [
	"en-US",
	"es-419",
	"de",
	"it",
	"te",
	"th",
	"hi",
	"my",
	"zh-Hans",
	"fr",
];

describe("resolveLocale", () => {
	test("maps Simplified Chinese variants to zh-Hans without capturing Traditional Chinese", () => {
		for (const tag of [
			"zh",
			"zh-CN",
			"zh-SG",
			"zh-MY",
			"zh-Hans",
			"zh-Hans-CN",
			"zh-Hans-SG",
			"zh-Hans-US",
			"zh-Hans-HK",
			"zh-Hans-TW",
			"zh_CN",
		]) {
			expect(resolveLocale(tag, ALL_TEN)).toBe("zh-Hans");
			expect(resolveLocale(tag, ["en-US"])).toBe("en-US");
		}
		for (const tag of [
			"zh-TW",
			"zh-HK",
			"zh-MO",
			"zh-Hant",
			"zh-Hant-TW",
			"zh-Hant-HK",
			"zh-Hant-CN",
			"zh-TW-u-nu-hans",
			"zh-Latn",
		]) {
			expect(resolveLocale(tag, ALL_TEN)).toBe("en-US");
			expect(resolveLocale(tag, ["en-US", "zh-Hans"])).toBe("en-US");
		}
		expect(resolveLocale(undefined, ["en-US", "zh-Hans"])).toBe("zh-Hans");
		expect(resolveLocale("zh-TW", [...ALL_TEN, "zh-Hant"])).toBe("zh-Hant");
		expect(resolveLocale("es-MX", ALL_TEN)).toBe("es-419");
		expect(resolveLocale("fr-CA", ALL_TEN)).toBe("fr");
		expect(resolveLocale("th-TH", ALL_TEN)).toBe("th");
	});
});
