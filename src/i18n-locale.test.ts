// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import { describe, expect, test } from "bun:test";
import {
	type LocaleRuntime,
	SOURCE_LOCALE,
	currentLocale,
	hreflangFor,
	htmlLang,
	localeAutonym,
	localeDir,
	localeSlug,
	resolveLocale,
	t,
	withLocale,
} from "../i18n/lookup";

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
			"zh-u-ca-gregory",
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
		expect(resolveLocale("zh-TW", [...ALL_TEN, "zh-Hant"])).toBe("zh-Hant");
	});

	test("blocks browser-injected trailing bare zh after Traditional or non-Hans Chinese", () => {
		expect(resolveLocale("zh-TW,zh;q=0.9,en-US;q=0.8,en;q=0.7", ALL_TEN)).toBe(
			"en-US",
		);
		expect(resolveLocale("zh-HK,zh-TW;q=0.9,zh;q=0.8,en;q=0.7", ALL_TEN)).toBe(
			"en-US",
		);
		expect(resolveLocale("zh-Hant,zh;q=0.9,de;q=0.8", ALL_TEN)).toBe("de");
		expect(resolveLocale("zh-Latn,zh;q=0.9,de;q=0.8", ALL_TEN)).toBe("de");
		expect(resolveLocale("zh;q=0.9,zh-TW;q=1.0", ALL_TEN)).toBe("en-US");
		expect(
			resolveLocale("zh-TW,zh;q=0.9,de;q=0.8", ["en-US", "zh", "de"]),
		).toBe("de");
		// Explicit Simplified secondary preference still wins.
		expect(resolveLocale("zh-TW,zh-CN;q=0.8", ALL_TEN)).toBe("zh-Hans");
		expect(resolveLocale("zh-TW,zh-Hans;q=0.8", ALL_TEN)).toBe("zh-Hans");
		expect(resolveLocale("zh-CN,zh;q=0.9,en;q=0.8", ALL_TEN)).toBe("zh-Hans");
		// Rejected zh-TW (q=0) does not suppress bare zh.
		expect(resolveLocale("zh-TW;q=0,zh;q=0.9", ALL_TEN)).toBe("zh-Hans");
	});

	test("handles Spanish siblings, CLDR 419 territories, script checks, and bare English", () => {
		for (const tag of [
			"es",
			"es-ES",
			"es-Latn",
			"es-Latn-ES",
			"es-ES,es;q=0.9",
			"es-419",
			"es-MX",
			"es-AR",
			"es-US",
			"es-CO",
			"es-BR",
		]) {
			expect(resolveLocale(tag, ALL_TEN)).toBe("es-419");
		}
		expect(resolveLocale("es-GQ", ALL_TEN)).toBe("en-US");
		expect(resolveLocale("es-Cyrl", ALL_TEN)).toBe("en-US");
		expect(resolveLocale("es-Cyrl-ES", ALL_TEN)).toBe("en-US");
		expect(resolveLocale("es-Cyrl-MX", ALL_TEN)).toBe("en-US");
		expect(resolveLocale("es-Cyrl-419", ALL_TEN)).toBe("en-US");
		expect(resolveLocale("hi-Latn", ALL_TEN)).toBe("en-US");
		for (const tag of ["pt", "pt-BR", "pt-PT", "pt-AO", "pt-PT,en;q=0.8"]) {
			expect(resolveLocale(tag, ["en-US", "pt-BR"])).toBe("pt-BR");
		}
		for (const tag of ["id", "id-ID", "id-Latn-ID", "ms-MY,id;q=0.8"]) {
			expect(resolveLocale(tag, ["en-US", "id"])).toBe("id");
		}
		expect(resolveLocale("ms-MY", ["en-US", "id"])).toBe("en-US");
		for (const tag of ["ja", "ja-JP", "ja-Jpan-JP", "tr-TR,ja;q=0.8"]) {
			expect(resolveLocale(tag, ["en-US", "ja"])).toBe("ja");
		}
		expect(resolveLocale("ja-Latn", ["en-US", "ja"])).toBe("en-US");
		for (const tag of ["ko", "ko-KR", "ko-Kore-KR", "tr-TR,ko;q=0.8"]) {
			expect(resolveLocale(tag, ["en-US", "ko"])).toBe("ko");
		}
		expect(resolveLocale("ko-Latn", ["en-US", "ko"])).toBe("en-US");
		for (const tag of ["mr", "mr-IN", "mr-Deva-IN", "tr-TR,mr;q=0.8"]) {
			expect(resolveLocale(tag, ["en-US", "hi", "mr"])).toBe("mr");
		}
		expect(resolveLocale("mr-Latn", ["en-US", "hi", "mr"])).toBe("en-US");
		for (const tag of ["vi", "vi-VN", "vi-Latn-VN", "tr-TR,vi;q=0.8"]) {
			expect(resolveLocale(tag, ["en-US", "vi"])).toBe("vi");
		}
		expect(resolveLocale("pt-Cyrl", ["en-US", "pt-BR"])).toBe("en-US");
		expect(resolveLocale("en,de;q=0.8", ALL_TEN)).toBe("en-US");
		expect(resolveLocale("en-GB,de;q=0.8", ALL_TEN)).toBe("en-US");
		expect(resolveLocale("en-Cyrl,de;q=0.8", ALL_TEN)).toBe("de");
		expect(resolveLocale("en-Cyrl-US,de;q=0.8", ALL_TEN)).toBe("de");
		expect(resolveLocale("fr-CA", ALL_TEN)).toBe("fr");
		expect(resolveLocale("th-TH", ALL_TEN)).toBe("th");
		expect(resolveLocale("de", ALL_TEN)).toBe("de");
	});

	test("skips invalid q values and wildcards per entry, preserves tie order, and defaults absent headers to en-US", () => {
		expect(resolveLocale("fr;q=1.5, de;q=0.8", ALL_TEN)).toBe("de");
		expect(resolveLocale("fr;q=bad, de;q=0.8", ALL_TEN)).toBe("de");
		expect(resolveLocale("fr;q=-0.1, de;q=0.8", ALL_TEN)).toBe("de");
		expect(resolveLocale("fr;q=0.5;q=0.9, de;q=0.4", ALL_TEN)).toBe("de");
		expect(resolveLocale("de;q=0.1234, fr;q=0.5", ALL_TEN)).toBe("fr");
		expect(resolveLocale("de;q=0, fr;q=0.5", ALL_TEN)).toBe("fr");
		expect(resolveLocale("*, de;q=0.5", ALL_TEN)).toBe("de");
		expect(resolveLocale("not a tag!!, it;q=0.7", ALL_TEN)).toBe("it");
		expect(resolveLocale("fr;q=0.8, de;q=0.8", ALL_TEN)).toBe("fr");
		expect(resolveLocale("de;q=0.8, fr;q=0.8", ALL_TEN)).toBe("de");
		expect(resolveLocale(undefined, ["en-US", "zh-Hans"])).toBe("en-US");
		expect(resolveLocale(null, ALL_TEN)).toBe("en-US");
		expect(resolveLocale("", ALL_TEN)).toBe("en-US");
	});
});

describe("locale metadata helpers", () => {
	test("maps slugs, htmlLang, hreflang, direction, and autonyms", () => {
		expect(localeSlug("en-US")).toBe("en");
		expect(localeSlug("zh-Hans")).toBe("zh-hans");
		expect(localeSlug("es-419")).toBe("es-419");
		expect(htmlLang("en-US")).toBe("en");
		expect(htmlLang("es-419")).toBe("es-419");
		expect(htmlLang("zh-Hans")).toBe("zh-Hans");
		expect(hreflangFor("en-US")).toBe("en");
		expect(hreflangFor("es-419")).toBe("es");
		expect(hreflangFor("zh-Hans")).toBe("zh-Hans");
		expect(hreflangFor("de")).toBe("de");
		expect(localeDir("en-US")).toBe("ltr");
		expect(localeDir("th")).toBe("ltr");
		expect(localeDir("ar")).toBe("rtl");
		expect(localeDir("he")).toBe("rtl");
		expect(localeDir("ar-Latn")).toBe("ltr");
		expect(localeAutonym("en-US")).toBe("English");
		expect(localeAutonym("de")).toBe("Deutsch");
		expect(localeAutonym("es-419")).toBe("español (Latinoamérica)");
		expect(localeAutonym("th")).toBe("ไทย");
		expect(localeAutonym("zh-Hans")).toBe("中文（简体）");
		expect(localeAutonym("ja").length).toBeGreaterThan(0);
	});
});

describe("withLocale async isolation", () => {
	test("overlapping async callbacks observe independent locales and revert outside", async () => {
		const runtime: LocaleRuntime = {
			packaged: ["en-US", "de"],
			render: (locale, id) => `${locale}:${id}`,
		};
		let releaseDe!: () => void;
		const deGate = new Promise<void>((resolve) => {
			releaseDe = resolve;
		});

		const first = withLocale(
			"de",
			async () => {
				const before = {
					locale: currentLocale(),
					lang: htmlLang(),
					text: t("trust.page.home"),
				};
				await deGate;
				return {
					before,
					after: {
						locale: currentLocale(),
						lang: htmlLang(),
						text: t("trust.page.home"),
					},
				};
			},
			runtime,
		);

		const second = withLocale(
			"en-US",
			async () => {
				await Promise.resolve();
				const snap = {
					locale: currentLocale(),
					lang: htmlLang(),
					text: t("trust.page.home"),
				};
				releaseDe();
				return snap;
			},
			runtime,
		);

		const [deRes, enRes] = await Promise.all([first, second]);
		expect(deRes.before.locale).toBe("de");
		expect(deRes.after.locale).toBe("de");
		expect(deRes.after.lang).toBe("de");
		expect(enRes.locale).toBe("en-US");
		expect(enRes.lang).toBe("en");
		expect(deRes.after.text).not.toBe(enRes.text);
		expect(deRes.after.text).toBe("de:trust.page.home");
		expect(enRes.text).toBe("en-US:trust.page.home");
		// Unpackaged tag defaults to source English.
		expect(withLocale("pt-BR", () => currentLocale(), runtime)).toBe(
			SOURCE_LOCALE,
		);
		// Outside any withLocale scope, source locale is restored.
		expect(currentLocale()).toBe(SOURCE_LOCALE);
		expect(htmlLang()).toBe("en");
	});
});

describe("shared generated Accept-Language negotiator parity", () => {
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

	test("matches strict RFC 9110 weights, CLDR es-419, script guards, and parent precedence", () => {
		for (const [header, expected] of [
			["de;q=1.,fr;q=0.9", "de"],
			["de;q=0.,th;q=0.5", "th"],
			["en-Cyrl-US,de;q=0.8", "de"],
			["de;,fr;q=0.5", "fr"],
			["de;ext=1,fr;q=0.5", "fr"],
			["de;q=0.9;q=0.5,my;q=0.4", "my"],
			["es", "es-419"],
			["es-ES", "es-419"],
			["es-Latn", "es-419"],
			["es-Latn-ES", "es-419"],
			["es-JP", "es-419"],
			["es-1996", "en-US"],
			["es-ES-1996", "en-US"],
			["zh-TW,zh-CN;q=0.8", "zh-Hans"],
			["zh-TW,zh-Hans;q=0.8", "zh-Hans"],
		] as const) {
			expect(resolveLocale(header, ALL_TEN)).toBe(expected);
		}
		expect(
			resolveLocale("zh-TW,zh;q=0.9,de;q=0.8", ["en-US", "zh", "de"]),
		).toBe("de");
		expect(resolveLocale("zh-CN", ["en-US", "zh", "zh-Hans"])).toBe("zh");
		expect(resolveLocale("en-GB", ["en", "en-US"])).toBe("en");
		expect(resolveLocale("zh-CN", ["zh-Hans"])).toBe("zh-Hans");
	});
});
