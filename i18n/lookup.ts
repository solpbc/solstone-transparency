// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

/**
 * Per-request catalog lookup and cookie-free Accept-Language negotiation for
 * trust.solstone.app. The compiled catalog in `i18n/generated/` is embedded at
 * bundle time; call sites pass a message id, never a sentence.
 *
 * Fluent bidi isolation stays off for LTR locales so English matches its exact
 * source bytes and copy-pasted text carries no stray FSI/PDI control marks.
 * Verifier shell command helpers explicitly pass `{ isolating: false }` even
 * under RTL locales so commands remain safe to copy verbatim.
 */

import { AsyncLocalStorage } from "node:async_hooks";
import { ARG_TYPES, MESSAGE_IDS, type MessageId } from "./catalog-table";
import { render } from "./generated/esm/transparency/api.mjs";
import { CATALOGS } from "./generated/esm/transparency/catalogs.mjs";

export const SOURCE_LOCALE = "en-US";
export const PACKAGED_LOCALES: readonly string[] = Object.keys(CATALOGS);

export interface LocaleRuntime {
	readonly packaged: readonly string[];
	readonly render: typeof render;
}

interface LocaleStore {
	readonly locale: string;
	readonly runtime: LocaleRuntime;
}

const DEFAULT_RUNTIME: LocaleRuntime = {
	packaged: PACKAGED_LOCALES,
	render,
};

const requestLocale = new AsyncLocalStorage<LocaleStore>();

const ES_419_REGIONS = new Set([
	"AR",
	"BO",
	"BR",
	"BZ",
	"CL",
	"CO",
	"CR",
	"CU",
	"DO",
	"EC",
	"GT",
	"HN",
	"MX",
	"NI",
	"PA",
	"PE",
	"PR",
	"PY",
	"SV",
	"US",
	"UY",
	"VE",
]);

const SIBLING_LOCALES: Readonly<Record<string, string>> = {
	es: "es-419",
	"es-es": "es-419",
};

const RTL_LANGUAGES = new Set([
	"ar",
	"dv",
	"fa",
	"he",
	"ku",
	"ps",
	"sd",
	"ug",
	"ur",
	"yi",
]);

const RTL_SCRIPTS = new Set(["Arab", "Hebr", "Nkoo", "Syrc", "Thaa"]);

const AUTONYMS: Readonly<Record<string, string>> = {
	"en-US": "English",
	de: "Deutsch",
	"es-419": "español (Latinoamérica)",
	fr: "français",
	it: "italiano",
	hi: "हिन्दी",
	te: "తెలుగు",
	th: "ไทย",
	my: "မြန်မာ",
	"zh-Hans": "中文（简体）",
};

const Q_VALUE_RE = /^(?:0(?:\.\d{0,3})?|1(?:\.0{0,3})?)$/;

function parseLocale(rawTag: string): Intl.Locale | null {
	const normalized = rawTag.trim().replaceAll("_", "-");
	if (!normalized || normalized === "*") return null;
	try {
		return new Intl.Locale(normalized);
	} catch {
		return null;
	}
}

function matchPackagedLocale(
	loc: Intl.Locale,
	packaged: readonly string[],
	blockBareZh: boolean,
): { matched: string | undefined; blockBareZh: boolean } {
	const find = (candidate: string) =>
		packaged.find((item) => item.toLowerCase() === candidate.toLowerCase());
	const lang = loc.language;
	if (lang === "zh" && !loc.script && !loc.region && blockBareZh) {
		return { matched: undefined, blockBareZh: true };
	}
	const exact = find(loc.baseName);
	if (exact) return { matched: exact, blockBareZh };
	const max = loc.maximize();
	const matchesScript = (candidate: string): boolean => {
		const parsed = parseLocale(candidate);
		return parsed !== null && parsed.maximize().script === max.script;
	};
	if (lang === "zh") {
		if (max.script === "Hans") {
			return { matched: find("zh-Hans") ?? find("zh"), blockBareZh };
		}
		if (max.script === "Hant") {
			const hant = find("zh-Hant");
			return hant
				? { matched: hant, blockBareZh }
				: { matched: undefined, blockBareZh: true };
		}
		return { matched: undefined, blockBareZh: true };
	}
	if (loc.script && loc.region) {
		const matched = find(`${lang}-${loc.script}-${loc.region}`);
		if (matched) return { matched, blockBareZh };
	}
	if (loc.region) {
		const matched = find(`${lang}-${loc.region}`);
		if (matched && matchesScript(matched)) return { matched, blockBareZh };
	}
	if (
		lang === "es" &&
		max.script === "Latn" &&
		loc.region &&
		ES_419_REGIONS.has(loc.region)
	) {
		const matched = find("es-419");
		if (matched) return { matched, blockBareZh };
	}
	if (loc.script) {
		const matched = find(`${lang}-${loc.script}`);
		if (matched) return { matched, blockBareZh };
	}
	if (lang === "en" && max.script === "Latn") {
		const matched = find(SOURCE_LOCALE) ?? find("en");
		if (matched) return { matched, blockBareZh };
	}
	const bare = packaged.find((item) => {
		const parsed = parseLocale(item);
		return (
			parsed !== null &&
			parsed.language === lang &&
			!parsed.region &&
			parsed.maximize().script === max.script
		);
	});
	if (bare) return { matched: bare, blockBareZh };
	if (!loc.script || loc.script === "Latn") {
		const siblingKey = (
			loc.region ? `${lang}-${loc.region}` : lang
		).toLowerCase();
		const sibling = SIBLING_LOCALES[siblingKey];
		if (sibling) {
			const matched = find(sibling);
			if (matched) return { matched, blockBareZh };
		}
	}
	return { matched: undefined, blockBareZh };
}

export function activePackagedLocales(): readonly string[] {
	return requestLocale.getStore()?.runtime.packaged ?? PACKAGED_LOCALES;
}

export function orderedPackagedLocales(
	packaged: readonly string[] = activePackagedLocales(),
): readonly string[] {
	const others = packaged
		.filter((loc) => loc !== SOURCE_LOCALE)
		.sort((a, b) => a.localeCompare(b, "en"));
	return packaged.includes(SOURCE_LOCALE) ? [SOURCE_LOCALE, ...others] : others;
}

export function currentLocale(): string {
	return requestLocale.getStore()?.locale ?? SOURCE_LOCALE;
}

export function withLocale<T>(
	locale: string,
	fn: () => T,
	runtime?: LocaleRuntime,
): T {
	const rt = runtime ?? requestLocale.getStore()?.runtime ?? DEFAULT_RUNTIME;
	const active = rt.packaged.includes(locale) ? locale : SOURCE_LOCALE;
	return requestLocale.run({ locale: active, runtime: rt }, fn);
}

export function resolveLocale(
	acceptLanguage: string | null | undefined,
	packaged: readonly string[] = activePackagedLocales(),
): string {
	if (!acceptLanguage || packaged.length <= 1) return SOURCE_LOCALE;
	const entries = acceptLanguage
		.split(",")
		.map((part, index) => {
			const [rawTag = "", ...params] = part.trim().split(";");
			let q = 1;
			let seenQ = false;
			let valid = true;
			for (const param of params) {
				const trimmed = param.trim().toLowerCase();
				if (trimmed.length === 0) continue;
				if (!trimmed.startsWith("q=") || seenQ) {
					valid = false;
					break;
				}
				seenQ = true;
				const rawQ = trimmed.slice(2);
				if (!Q_VALUE_RE.test(rawQ)) {
					valid = false;
					break;
				}
				q = Number(rawQ);
			}
			return { tag: rawTag.trim(), q, valid, index };
		})
		.filter(
			(entry) =>
				entry.valid && entry.tag.length > 0 && entry.tag !== "*" && entry.q > 0,
		)
		.sort((a, b) => b.q - a.q || a.index - b.index);

	let blockBareZh = false;
	for (const { tag } of entries) {
		const loc = parseLocale(tag);
		if (!loc) continue;
		const result = matchPackagedLocale(loc, packaged, blockBareZh);
		blockBareZh = result.blockBareZh;
		if (result.matched) return result.matched;
	}
	return SOURCE_LOCALE;
}

export function htmlLang(locale: string = currentLocale()): string {
	return locale === SOURCE_LOCALE ? "en" : locale;
}

export function localeSlug(locale: string): string {
	return locale === SOURCE_LOCALE ? "en" : locale.toLowerCase();
}

export function hreflangFor(locale: string): string {
	if (locale === SOURCE_LOCALE) return "en";
	// Google Search Central does not accept UN M.49 macro-region codes in hreflang.
	if (locale === "es-419") return "es";
	return locale;
}

export function isRtlLocale(locale: string = currentLocale()): boolean {
	const parsed = parseLocale(locale);
	if (!parsed) return false;
	const script = parsed.script ?? parsed.maximize().script;
	if (script) return RTL_SCRIPTS.has(script);
	return RTL_LANGUAGES.has(parsed.language);
}

export function localeDir(locale: string = currentLocale()): "ltr" | "rtl" {
	return isRtlLocale(locale) ? "rtl" : "ltr";
}

export function localeAutonym(locale: string): string {
	const known = AUTONYMS[locale];
	if (known !== undefined) return known;
	try {
		const display = new Intl.DisplayNames([locale], { type: "language" }).of(
			locale === SOURCE_LOCALE ? "en" : locale,
		);
		if (display && display.length > 0) return display;
	} catch {
		// Fall through to raw tag for unrecognized tags.
	}
	return locale;
}

export { MESSAGE_IDS, type MessageId };

const DECIMAL = /^(0|[1-9][0-9]*)$/;

export type CatalogArg = string | number | boolean;

export type CatalogRef = {
	readonly id: MessageId;
	readonly args: Readonly<Record<string, string | number>>;
};

export function msg(
	id: MessageId,
	args: Readonly<Record<string, string | number>> = {},
): CatalogRef {
	return { id, args };
}

export function resolveCatalogText(value: string | CatalogRef): string {
	return typeof value === "string" ? value : t(value.id, value.args);
}

export function t(
	id: MessageId,
	args: Readonly<Record<string, CatalogArg>> = {},
	options?: { readonly isolating?: boolean },
): string {
	const spec = ARG_TYPES[id];
	const pairs: [string, string | number | boolean][] = [];
	for (const name of Object.keys(spec)) {
		const raw = args[name];
		if (raw === undefined) throw new Error(`message ${id} missing ${name}`);
		const kind = spec[name];
		if (
			(kind === "cardinal" || kind === "integer") &&
			typeof raw === "string" &&
			DECIMAL.test(raw)
		) {
			pairs.push([name, Number(raw)]);
			continue;
		}
		pairs.push([name, raw]);
	}
	for (const name of Object.keys(args)) {
		if (spec[name] === undefined) {
			throw new Error(`message ${id} unknown ${name}`);
		}
	}
	const store = requestLocale.getStore();
	const locale = store?.locale ?? SOURCE_LOCALE;
	const renderFn = store?.runtime.render ?? render;
	const useIsolating = options?.isolating ?? isRtlLocale(locale);
	const text = renderFn(locale, id, pairs, { useIsolating });
	if (typeof text !== "string" || text.length === 0) {
		throw new Error(`message ${id} rendered empty`);
	}
	return text;
}
