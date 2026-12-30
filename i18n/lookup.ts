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
import {
	negotiateAcceptLanguage,
	render,
} from "./generated/esm/transparency/api.mjs";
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
	id: "Bahasa Indonesia",
	ja: "日本語",
	ko: "한국어",
	mr: "मराठी",
	vi: "Tiếng Việt",
	"pt-BR": "português (Brasil)",
	"zh-Hans": "中文（简体）",
};

function parseLocale(rawTag: string): Intl.Locale | null {
	const normalized = rawTag.trim().replaceAll("_", "-");
	if (!normalized || normalized === "*") return null;
	try {
		return new Intl.Locale(normalized);
	} catch {
		return null;
	}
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
	return negotiateAcceptLanguage(acceptLanguage, packaged, {
		fallback: SOURCE_LOCALE,
	});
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
	// The one Portuguese edition serves Portuguese searches from any region.
	if (locale === "pt-BR") return "pt";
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
