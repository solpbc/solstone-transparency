// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

/**
 * Durable pre-interpolation en-XA pseudo-locale gate for trust.solstone.app.
 * Zero new dependencies; runs hermetically under Bun without mutating
 * i18n/generated/ or hitting the network.
 *
 * Usage:
 *   bun scripts/pseudo-locale.ts --strict
 *   bun scripts/pseudo-locale.ts --strict --dump-html /var/tmp/trust-enxa
 *   bun scripts/pseudo-locale.ts --strict --json /var/tmp/trust-enxa.json
 */

import { createHash } from "node:crypto";
import {
	mkdirSync,
	readFileSync,
	readdirSync,
	statSync,
	writeFileSync,
} from "node:fs";
import { dirname, join, resolve } from "node:path";
import { ARG_TYPES, MESSAGE_IDS } from "../i18n/catalog-table";
import { CATALOGS } from "../i18n/generated/esm/transparency/catalogs.mjs";
import {
	FluentBundle,
	FluentResource,
} from "../i18n/generated/esm/vendor/fluent-bundle/index.js";
import { type LocaleRuntime, localeAutonym, withLocale } from "../i18n/lookup";
import { buildPortalModel } from "../src/legacy/adapter";
import {
	FakeFetcher,
	TEST_KEY_FILENAME,
	generateThrowawayKeypair,
	seedProductChain,
} from "../src/legacy/test-helpers";
import type { PortalModelResult } from "../src/legacy/types";
import { handle } from "../src/portal/handle";
import { renderV2Version } from "../src/portal/pages";
import { PORTAL_CSS } from "../src/portal/stylesheet";
import { WHITEPAPER_VERSIONS, localDay } from "../src/portal/whitepapers";
import { buildV2Model, parseExpectation } from "../src/v2view/build";
import {
	SYNTHETIC_DOES_NOT_PROVE,
	SYNTHETIC_DOES_PROVE,
	buildFixture,
	fixtureFetcher,
	fixtureMigrationFetcher,
	flipLastByte,
} from "../src/v2view/fixture.test-support";
import { ABSENT_NO_PIN, type V2Model } from "../src/v2view/types";

const REPO_ROOT = resolve(import.meta.dir, "..");
const GENERATED_DIR = join(REPO_ROOT, "i18n/generated");
const NOW_V1 = new Date("2026-06-01T00:00:00Z");
const BUILD_AT = new Date("2026-09-07T12:00:00.000Z");
const NOW_V2 = new Date("2026-09-08T12:00:00.000Z");
const V2_BASE = {
	metadataBase: "https://transparency.solstone.app/staging/v2/metadata",
	targetsBase: "https://transparency.solstone.app/staging/v2/targets",
};

const ENUM_SELECTOR_ARGS: Readonly<Record<string, string>> = {
	"trust.home.registerrow": "state",
	"trust.home.verifylead": "lead",
	"trust.keys.linklabel": "label",
	"trust.verify.advisoriesbody": "kind",
};

function isEnumSelectorArg(id: string, argName: string): boolean {
	const selector = ENUM_SELECTOR_ARGS[id];
	if (selector === undefined) {
		throw new Error(`missing enum selector mapping for ${id}`);
	}
	return selector === argName;
}

const CONSENT_LOCKED_IDS = new Set(["trust.copy.solstoneisatrademarkofsolpbc"]);
const VERBATIM_LOCKED_IDS = new Set(["trust.about.body"]);

const VOWEL_MAP: Record<string, string> = {
	a: "áá",
	e: "éé",
	i: "íí",
	o: "óó",
	u: "úú",
	A: "ÁÁ",
	E: "ÉÉ",
	I: "ÍÍ",
	O: "ÓÓ",
	U: "ÚÚ",
};

const ALL_TEN = [
	"en-US",
	"de",
	"es-419",
	"fr",
	"hi",
	"id",
	"it",
	"ja",
	"ko",
	"mr",
	"my",
	"pt-BR",
	"te",
	"th",
	"vi",
	"zh-Hans",
];

function parseArgs(argv: string[]): {
	strict: boolean;
	dumpHtml: string | null;
	jsonOut: string | null;
} {
	let strict = false;
	let dumpHtml: string | null = null;
	let jsonOut: string | null = null;
	for (let i = 0; i < argv.length; i += 1) {
		const arg = argv[i];
		if (arg === "--strict") strict = true;
		else if (arg === "--dump-html" && argv[i + 1]) {
			dumpHtml = argv[i + 1] ?? null;
			i += 1;
		} else if (arg === "--json" && argv[i + 1]) {
			jsonOut = argv[i + 1] ?? null;
			i += 1;
		} else {
			throw new Error(`unknown argument: ${arg}`);
		}
	}
	return { strict, dumpHtml, jsonOut };
}

function digestDir(dir: string): string {
	const hash = createHash("sha256");
	const walk = (abs: string, rel: string) => {
		const entries = readdirSync(abs).sort((a, b) => a.localeCompare(b, "en"));
		for (const name of entries) {
			const childAbs = join(abs, name);
			const childRel = rel === "" ? name : `${rel}/${name}`;
			if (statSync(childAbs).isDirectory()) {
				walk(childAbs, childRel);
			} else {
				hash.update(childRel);
				hash.update("\0");
				hash.update(readFileSync(childAbs));
				hash.update("\0");
			}
		}
	};
	walk(dir, "");
	return hash.digest("hex");
}

function decodeHex(hex: string): string {
	return Buffer.from(hex, "hex").toString("utf8");
}

function encodeHex(text: string): string {
	return Buffer.from(text, "utf8").toString("hex");
}

function isLockedId(msgId: string): boolean {
	return (
		msgId.startsWith("trust.diag.") ||
		CONSENT_LOCKED_IDS.has(msgId) ||
		VERBATIM_LOCKED_IDS.has(msgId)
	);
}

function expandVowels(text: string): string {
	let out = "";
	for (const ch of text) {
		out += VOWEL_MAP[ch] ?? ch;
	}
	return out;
}

function pseudoTextNode(text: string): string {
	if (!/[A-Za-z]/.test(text)) return text;
	const match = /^(\s*)([\s\S]*?)(\s*)$/.exec(text);
	if (!match) return `⟦${expandVowels(text)}⟧`;
	const [, lead = "", core = "", trail = ""] = match;
	if (!/[A-Za-z]/.test(core)) return text;
	return `${lead}⟦${expandVowels(core)}⟧${trail}`;
}

function collectStringLiterals(node: unknown, out: Set<string>): void {
	if (!node || typeof node !== "object") return;
	if (Array.isArray(node)) {
		for (const item of node) collectStringLiterals(item, out);
		return;
	}
	const rec = node as Record<string, unknown>;
	if (rec.type === "str" && typeof rec.value === "string") {
		if (/[A-Za-z]/.test(rec.value)) out.add(rec.value);
		return;
	}
	if (rec.type === "select") {
		if (Array.isArray(rec.variants)) {
			for (const variant of rec.variants) {
				collectStringLiterals((variant as Record<string, unknown>).value, out);
			}
		}
		return;
	}
	if (rec.type === "func" && Array.isArray(rec.args)) {
		for (const a of rec.args) collectStringLiterals(a, out);
	}
}

function transformPattern(node: unknown): unknown {
	if (typeof node === "string") return pseudoTextNode(node);
	if (Array.isArray(node)) return node.map((elem) => transformPattern(elem));
	if (node && typeof node === "object") {
		const rec = node as Record<string, unknown>;
		if (rec.type === "select" && Array.isArray(rec.variants)) {
			return {
				...rec,
				variants: rec.variants.map((variant) => {
					const v = variant as Record<string, unknown>;
					return { ...v, value: transformPattern(v.value) };
				}),
			};
		}
	}
	return node;
}

const VERIFY_ONLY_LITERAL_IDS = new Set([
	"trust.copy.thecommandprintedacceptedandexited0theregist",
	"trust.copy.thecommandprintedacceptedreleaserecordandexit",
	"trust.copy.thecommandprintedrejectedwithareasonandexite1",
	"trust.copy.thecommandprintedrejectedwithareasonandexite2",
	"trust.page.acceptedexit0",
	"trust.page.acceptedreleaserecordexit0",
	"trust.page.rejectedexit11",
	"trust.page.rejectedexit12",
]);

const VERSION_SEQ_LITERAL_IDS = new Set([
	"trust.page.seqseqgenesis",
	"trust.page.seqseqpreviousversion",
]);

interface PseudoSetup {
	runtime: LocaleRuntime;
	protectedLiterals: Set<string>;
	verifyProtectedLiterals: Set<string>;
	enumVariants: Map<string, string[]>;
	diagRegexes: RegExp[];
	aboutLines: Set<string>;
	consentText: string;
	diagCount: number;
	transformedCount: number;
	resourceKeys: Map<string, string>;
}

function buildPseudoSetup(): PseudoSetup {
	const enUsCatalog = CATALOGS["en-US"];
	if (enUsCatalog === undefined) {
		throw new Error("missing en-US catalog");
	}
	const rawResource = new FluentResource(enUsCatalog);
	const protectedLiterals = new Set<string>();
	const verifyProtectedLiterals = new Set<string>();
	const enumVariants = new Map<string, string[]>();
	const resourceKeys = new Map<string, string>();
	const diagRegexes: RegExp[] = [];
	const aboutLines = new Set<string>();
	let consentText = "";
	let diagCount = 0;
	let transformedCount = 0;

	const transformedBody: unknown[] = [];
	const refBundle = new FluentBundle("en-US", { useIsolating: false });
	refBundle.addResource(new FluentResource(enUsCatalog));

	const msgToEntries = new Map<
		string,
		{ id: string; msgId: string; value: unknown }[]
	>();
	for (const rawEntry of rawResource.body as {
		id: string;
		value: unknown;
		attributes: Record<string, unknown>;
	}[]) {
		const match = /^m([0-9a-f]+)(?:_v([0-9a-f]+))?$/.exec(rawEntry.id);
		if (!match?.[1]) {
			throw new Error(`unexpected resource key shape: ${rawEntry.id}`);
		}
		const msgId = decodeHex(match[1]);
		if (match[2] !== undefined) {
			const variant = decodeHex(match[2]);
			const list = enumVariants.get(msgId) ?? [];
			list.push(variant);
			enumVariants.set(msgId, list);
		} else {
			resourceKeys.set(msgId, rawEntry.id);
		}
		const entries = msgToEntries.get(msgId) ?? [];
		entries.push({ id: rawEntry.id, msgId, value: rawEntry.value });
		msgToEntries.set(msgId, entries);

		if (VERIFY_ONLY_LITERAL_IDS.has(msgId)) {
			collectStringLiterals(rawEntry.value, verifyProtectedLiterals);
		} else if (
			!msgId.startsWith("trust.verify.") &&
			!VERBATIM_LOCKED_IDS.has(msgId) &&
			!VERSION_SEQ_LITERAL_IDS.has(msgId)
		) {
			collectStringLiterals(rawEntry.value, protectedLiterals);
		}

		if (isLockedId(msgId)) {
			transformedBody.push(rawEntry);
			if (msgId.startsWith("trust.diag.")) {
				diagCount += 1;
				diagRegexes.push(diagPatternToRegex(rawEntry.value));
			} else if (VERBATIM_LOCKED_IDS.has(msgId)) {
				const rendered = refBundle.formatPattern(rawEntry.value as never, {});
				for (const line of rendered.split("\n")) {
					const trimmed = line.trim();
					if (trimmed.length > 0) aboutLines.add(trimmed);
				}
			} else if (CONSENT_LOCKED_IDS.has(msgId)) {
				consentText = refBundle.formatPattern(rawEntry.value as never, {});
			}
		} else {
			transformedCount += 1;
			transformedBody.push({
				...rawEntry,
				value: transformPattern(rawEntry.value),
			});
		}
	}

	const expectedSet = new Set<string>(MESSAGE_IDS);
	for (const id of expectedSet) {
		if (!msgToEntries.has(id)) {
			throw new Error(`missing message in en-US catalog: ${id}`);
		}
	}
	for (const id of msgToEntries.keys()) {
		if (!expectedSet.has(id)) {
			throw new Error(`unexpected message in en-US catalog: ${id}`);
		}
	}

	const pseudoResource = { body: transformedBody } as FluentResource;
	const bundleCache = new Map<string, FluentBundle>();
	const getBundle = (useIsolating: boolean): FluentBundle => {
		const key = String(useIsolating);
		const cached = bundleCache.get(key);
		if (cached) return cached;
		const bundle = new FluentBundle("en-US", { useIsolating });
		const errors = bundle.addResource(pseudoResource);
		if (errors.length > 0) {
			throw new Error(`pseudo bundle errors: ${errors.join(", ")}`);
		}
		bundleCache.set(key, bundle);
		return bundle;
	};

	const renderPseudo = (
		_locale: string,
		messageId: string,
		args: ReadonlyArray<readonly [string, unknown]> = [],
		options?: { readonly useIsolating?: boolean },
	): string => {
		const useIsolating = options?.useIsolating ?? false;
		const spec = ARG_TYPES[messageId as (typeof MESSAGE_IDS)[number]];
		if (!spec) throw new Error(`unknown message id: ${messageId}`);
		const fArgs: Record<string, string | number> = {};
		const variants = enumVariants.get(messageId);
		let targetKey = resourceKeys.get(messageId);
		let selectorName: string | null = null;
		let selectorValue: string | null = null;
		for (const [k, v] of args) {
			const kind = spec[k];
			if (kind === "string") {
				fArgs[k] = String(v);
				if (
					variants &&
					isEnumSelectorArg(messageId, k) &&
					variants.includes(String(v))
				) {
					selectorName = k;
					selectorValue = String(v);
				}
			} else if (kind === "boolean") {
				fArgs[k] = v ? "true" : "false";
			} else if (kind === "cardinal" || kind === "integer") {
				const num =
					v && typeof v === "object" && "value" in v
						? Number((v as { value: number }).value)
						: Number(v);
				fArgs[k] = num;
				if (kind === "cardinal") {
					fArgs.i18nCategory = Math.abs(num) === 1 ? "one" : "other";
				}
			}
		}
		if (variants && variants.length > 0) {
			if (selectorName !== null && selectorValue !== null) {
				targetKey = `m${encodeHex(messageId)}_v${encodeHex(selectorValue)}`;
			} else {
				throw new Error(
					`unmapped enum selector for ${messageId}: args=${JSON.stringify(args)} valid=${variants.join(",")}`,
				);
			}
		}
		if (!targetKey) throw new Error(`missing targetKey for ${messageId}`);
		const bundle = getBundle(useIsolating);
		const msg = bundle.getMessage(targetKey);
		if (!msg?.value) throw new Error(`missing pseudo message: ${targetKey}`);
		const errors: Error[] = [];
		const out = bundle.formatPattern(msg.value, fArgs, errors);
		if (errors.length > 0) {
			throw new Error(
				`pseudo format error on ${messageId}: ${errors.join(", ")}`,
			);
		}
		return out;
	};

	return {
		runtime: { packaged: ALL_TEN, render: renderPseudo },
		protectedLiterals,
		verifyProtectedLiterals,
		enumVariants,
		diagRegexes,
		aboutLines,
		consentText,
		diagCount,
		transformedCount,
		resourceKeys,
	};
}

function escapeRegExp(s: string): string {
	return s.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
}

function diagPatternToRegex(value: unknown): RegExp {
	if (typeof value === "string") {
		return new RegExp(`^${escapeRegExp(value)}$`);
	}
	if (Array.isArray(value)) {
		const parts = value.map((elem) =>
			typeof elem === "string" ? escapeRegExp(elem) : "[\\s\\S]+?",
		);
		return new RegExp(`^${parts.join("")}$`);
	}
	return /$^/;
}

function stripBracketed(text: string): string {
	return text.replace(/⟦[^⟦⟧]*⟧/g, " ");
}

function checkBalancedBrackets(text: string): string | null {
	let depth = 0;
	for (const ch of text) {
		if (ch === "⟦") {
			depth += 1;
			if (depth > 1) return "nested ⟦";
		} else if (ch === "⟧") {
			depth -= 1;
			if (depth < 0) return "unmatched ⟧";
		}
	}
	return depth === 0 ? null : "unclosed ⟦";
}

function patternHasStaticLetters(value: unknown): boolean {
	if (typeof value === "string") return /[A-Za-z]/.test(value);
	if (Array.isArray(value))
		return value.some((e) => patternHasStaticLetters(e));
	if (value && typeof value === "object") {
		const rec = value as Record<string, unknown>;
		if (rec.type === "select" && Array.isArray(rec.variants)) {
			return rec.variants.every((v) =>
				patternHasStaticLetters((v as Record<string, unknown>).value),
			);
		}
	}
	return false;
}

function patternReferencesVar(value: unknown, name: string): boolean {
	if (!value || typeof value !== "object") return false;
	if (Array.isArray(value)) {
		return value.some((e) => patternReferencesVar(e, name));
	}
	const rec = value as Record<string, unknown>;
	if (rec.type === "var" && rec.name === name) return true;
	if (rec.type === "func" && Array.isArray(rec.args)) {
		return rec.args.some((a) => patternReferencesVar(a, name));
	}
	if (rec.type === "select" && Array.isArray(rec.variants)) {
		return rec.variants.some((v) =>
			patternReferencesVar((v as Record<string, unknown>).value, name),
		);
	}
	return false;
}

function runCatalogSelfTest(setup: PseudoSetup): {
	messagesChecked: number;
	variantChecks: number;
} {
	const enUsCatalog = CATALOGS["en-US"];
	if (enUsCatalog === undefined) {
		throw new Error("missing en-US catalog");
	}
	const rawResource = new FluentResource(enUsCatalog);
	const entryByKey = new Map<string, { value: unknown }>();
	for (const entry of rawResource.body as { id: string; value: unknown }[]) {
		entryByKey.set(entry.id, entry);
	}
	let messagesChecked = 0;
	let variantChecks = 0;

	for (const id of MESSAGE_IDS) {
		const spec = ARG_TYPES[id];
		const variants = setup.enumVariants.get(id);
		const testVariants: (string | null)[] =
			variants && variants.length > 0 ? variants : [null];
		const hasCardinal = Object.values(spec).includes("cardinal");
		const counts = hasCardinal ? [1, 2] : [2];

		for (const variant of testVariants) {
			for (const count of counts) {
				const pairs: [string, string | number | boolean][] = [];
				const stringTokens: { name: string; token: string }[] = [];
				for (const [argName, kind] of Object.entries(spec)) {
					if (kind === "string") {
						if (
							variant !== null &&
							variants?.includes(variant) &&
							isEnumSelectorArg(id, argName)
						) {
							pairs.push([argName, variant]);
						} else {
							const token = `ARGTOK_${argName.toUpperCase()}_END`;
							pairs.push([argName, token]);
							stringTokens.push({ name: argName, token });
						}
					} else if (kind === "cardinal" || kind === "integer") {
						pairs.push([argName, count]);
					} else if (kind === "boolean") {
						pairs.push([argName, true]);
					}
				}
				const rendered = setup.runtime.render("de", id, pairs, {
					useIsolating: false,
				});
				const bracketErr = checkBalancedBrackets(rendered);
				if (bracketErr) {
					throw new Error(
						`self-test bracket error in ${id}: ${bracketErr} -> ${rendered}`,
					);
				}
				const key =
					variant !== null
						? `m${encodeHex(id)}_v${encodeHex(variant)}`
						: (setup.resourceKeys.get(id) ?? "");
				const rawEntry = entryByKey.get(key);
				if (!rawEntry) throw new Error(`self-test missing raw entry ${key}`);

				if (!isLockedId(id) && patternHasStaticLetters(rawEntry.value)) {
					if (!rendered.includes("⟦")) {
						throw new Error(
							`self-test missing pseudo brackets in ${id}: ${rendered}`,
						);
					}
				}
				const stripped = stripBracketed(rendered);
				for (const { name, token } of stringTokens) {
					if (
						patternReferencesVar(rawEntry.value, name) &&
						!stripped.includes(token)
					) {
						throw new Error(
							`self-test: bracket swallowed arg ${name} in ${id}: rendered=${rendered}`,
						);
					}
				}
				variantChecks += 1;
			}
		}
		messagesChecked += 1;
	}

	// Verify non-default enum branches fire distinctly in en-XA.
	const rowEmpty = setup.runtime.render(
		"de",
		"trust.home.registerrow",
		[
			["state", "empty"],
			["date", ""],
			["version", ""],
		],
		{ useIsolating: false },
	);
	const rowHas = setup.runtime.render(
		"de",
		"trust.home.registerrow",
		[
			["state", "hasrecord"],
			["date", "SYNTH_DATE"],
			["version", "SYNTH_VER"],
		],
		{ useIsolating: false },
	);
	if (rowEmpty === rowHas || !stripBracketed(rowHas).includes("SYNTH_VER")) {
		throw new Error(
			"self-test: enum branch parity failed for trust.home.registerrow",
		);
	}
	const leadV1 = setup.runtime.render(
		"de",
		"trust.home.verifylead",
		[["lead", "v1"]],
		{
			useIsolating: false,
		},
	);
	const leadV2 = setup.runtime.render(
		"de",
		"trust.home.verifylead",
		[["lead", "v2"]],
		{
			useIsolating: false,
		},
	);
	if (leadV1 === leadV2) {
		throw new Error("self-test: enum branch failed for trust.home.verifylead");
	}
	const keyV1 = setup.runtime.render(
		"de",
		"trust.keys.linklabel",
		[["label", "v1"]],
		{
			useIsolating: false,
		},
	);
	const keyV2 = setup.runtime.render(
		"de",
		"trust.keys.linklabel",
		[["label", "v2"]],
		{
			useIsolating: false,
		},
	);
	if (keyV1 === keyV2) {
		throw new Error("self-test: enum branch failed for trust.keys.linklabel");
	}
	const advNone = setup.runtime.render(
		"de",
		"trust.verify.advisoriesbody",
		[
			["kind", "none"],
			["body", ""],
		],
		{
			useIsolating: false,
		},
	);
	const advList = setup.runtime.render(
		"de",
		"trust.verify.advisoriesbody",
		[
			["kind", "list"],
			["body", "SYNTH_ADV_BODY"],
		],
		{
			useIsolating: false,
		},
	);
	if (
		advNone === advList ||
		!stripBracketed(advList).includes("SYNTH_ADV_BODY")
	) {
		throw new Error(
			"self-test: enum branch failed for trust.verify.advisoriesbody",
		);
	}

	// Ensure protected literal "sha256" stays untransformed and outside brackets.
	const v2Summary = setup.runtime.render(
		"de",
		"trust.copy.thisisthev2releaserecordofproductversionsig",
		[
			["product", "SYNTH_PROD"],
			["version", "SYNTH_VER"],
			["issued_at", "SYNTH_ISSUED"],
			["asserted_until", "SYNTH_UNTIL"],
		],
		{ useIsolating: false },
	);
	if (!stripBracketed(v2Summary).includes("sha256")) {
		throw new Error(
			`self-test: protected literal sha256 mutated or bracketed: ${v2Summary}`,
		);
	}

	return { messagesChecked, variantChecks };
}

function decodeHtmlEntities(s: string): string {
	return s
		.replace(/&#x([0-9a-fA-F]+);/g, (_, hex: string) =>
			String.fromCodePoint(Number.parseInt(hex, 16)),
		)
		.replace(/&#([0-9]+);/g, (_, dec: string) =>
			String.fromCodePoint(Number.parseInt(dec, 10)),
		)
		.replace(/&quot;/g, '"')
		.replace(/&#39;/g, "'")
		.replace(/&lt;/g, "<")
		.replace(/&gt;/g, ">")
		.replace(/&amp;/g, "&");
}

interface ExtractedSlot {
	source:
		| "text"
		| "title"
		| "placeholder"
		| "aria-label"
		| "attr-title"
		| "alt";
	value: string;
	inLangPicker: boolean;
}

function extractVisibleSlots(html: string): ExtractedSlot[] {
	if (/<script\b/i.test(html)) {
		throw new Error("unexpected <script> tag in rendered portal HTML");
	}
	const slots: ExtractedSlot[] = [];
	// Remove style blocks cleanly, then walk tags + text nodes.
	const cleaned = html.replace(/<style\b[^>]*>[\s\S]*?<\/style>/gi, "");
	const tokenRe = /(<[^>]+>)|([^<]+)/g;
	let inTitle = false;
	let inLangPicker = false;
	let detailsDepthInPicker = 0;

	let match = tokenRe.exec(cleaned);
	while (match !== null) {
		const tag = match[1];
		const text = match[2];
		if (tag !== undefined) {
			if (/^<title\b/i.test(tag)) inTitle = true;
			else if (/^<\/title>/i.test(tag)) inTitle = false;
			if (/^<details\b[^>]*class="lang-picker"/i.test(tag)) {
				inLangPicker = true;
				detailsDepthInPicker = 1;
			} else if (inLangPicker && /^<details\b/i.test(tag)) {
				detailsDepthInPicker += 1;
			} else if (inLangPicker && /^<\/details>/i.test(tag)) {
				detailsDepthInPicker -= 1;
				if (detailsDepthInPicker <= 0) inLangPicker = false;
			}
			const attrRe = /\b(placeholder|aria-label|title|alt)=(["'])(.*?)\2/gi;
			let attrMatch = attrRe.exec(tag);
			while (attrMatch !== null) {
				const attrName = (attrMatch[1] ?? "").toLowerCase();
				const attrVal = decodeHtmlEntities(attrMatch[3] ?? "").trim();
				if (attrVal.length > 0) {
					slots.push({
						source:
							attrName === "title"
								? "attr-title"
								: (attrName as "placeholder" | "aria-label" | "alt"),
						value: attrVal,
						inLangPicker,
					});
				}
				attrMatch = attrRe.exec(tag);
			}
		} else if (text !== undefined) {
			const decoded = decodeHtmlEntities(text).replace(/\s+/g, " ").trim();
			if (decoded.length > 0) {
				slots.push({
					source: inTitle ? "title" : "text",
					value: decoded,
					inLangPicker,
				});
			}
		}
		match = tokenRe.exec(cleaned);
	}
	return slots;
}

function scrubToken(s: string, tok: string): string {
	if (!s.includes(tok)) return s;
	if (/^[A-Za-z0-9_-]+$/.test(tok)) {
		return s.replace(new RegExp(`\\b${escapeRegExp(tok)}\\b`, "g"), " ");
	}
	return s.replaceAll(tok, " ");
}

function scrubAllowed(
	raw: string,
	slot: ExtractedSlot,
	setup: PseudoSetup,
	scenarioAllowed: readonly string[],
	isAboutRoute: boolean,
	isVerifyRoute: boolean,
	isVersionRoute: boolean,
): string {
	let s = raw;
	// Remove bracketed pseudo-locale text nodes first.
	s = stripBracketed(s);
	// Locked consent line (exact whole phrase).
	if (setup.consentText && s.includes(setup.consentText)) {
		s = s.replaceAll(setup.consentText, " ");
	}
	// Locked ABOUT.txt lines, strictly on /about/ only.
	if (isAboutRoute) {
		for (const line of setup.aboutLines) {
			if (line.length > 0 && s.includes(line)) {
				s = s.replaceAll(line, " ");
			}
		}
	}
	// Autonyms strictly inside the footer language picker.
	if (slot.inLangPicker) {
		for (const loc of ALL_TEN) {
			s = s.replaceAll(localeAutonym(loc), " ");
		}
	}
	// Locked trust.diag.* exact whole-message matches (longest first so a
	// shorter diagnostic prefix never eats the start of a longer one).
	const sortedDiag = [...setup.diagRegexes].sort(
		(a, b) => b.source.length - a.source.length,
	);
	for (const re of sortedDiag) {
		if (re.test(s.trim())) {
			return "";
		}
	}
	// Full URLs, witness lines, digests, keyids, and ISO timestamps run before
	// hostname literals so URLs are never split in half. Scenario literals run
	// before protected literals so full synthetic fixture claims match whole
	// instead of losing "sha256" in the middle.
	s = s
		.replace(/solpbc-tuf-root keyids?:?\s+[0-9a-f,\s]+/gi, " ")
		.replace(/solpbc-tuf-root v\d+\s+sha256:\s+[0-9a-f]{64}/g, " ")
		.replace(/https?:\/\/[^\s<>"')]+/g, " ")
		.replace(/\b[0-9a-f]{64}\b/g, " ")
		.replace(/\b[0-9A-F]{16}\b/g, " ")
		.replace(/\b\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?Z\b/g, " ");
	// Scenario-scoped distinctive fixture tokens (longest first).
	const sortedScenario = [...scenarioAllowed].sort(
		(a, b) => b.length - a.length,
	);
	for (const tok of sortedScenario) {
		if (s.includes(tok)) s = s.replaceAll(tok, " ");
	}
	// Exact Fluent StringLiteral protected tokens, longest first so phrases match whole.
	const activeProtected = [
		...setup.protectedLiterals,
		...(isVerifyRoute ? setup.verifyProtectedLiterals : []),
	].sort((a, b) => b.length - a.length);
	for (const tok of activeProtected) {
		s = scrubToken(s, tok);
	}
	if (isVersionRoute) {
		s = s.replace(/\bseq\b/g, " ");
	}
	// Remaining machine formats: target paths run before product IDs so
	// software/solstone-journal/2.0.1 is matched whole.
	s = s
		.replace(
			/\bsoftware\/[A-Za-z0-9._-]+\/[A-Za-z0-9._%+-]+(?:\/release-record\.json)?\b/g,
			" ",
		)
		.replace(/\b(?:policy\/dsse-authorization|keys\/dsse)\/\d+\.json\b/g, " ")
		.replace(
			/\b(?:solstone-journal|solstone-linux|solstone-windows|solstone-macos|solstone-tmux)\b/g,
			" ",
		)
		.replace(/\bsolpbc-transparency-1\.pub\b/g, " ")
		.replace(/\b(?=[0-9a-f]*[0-9])[0-9a-f]{7}\b/g, " ")
		.replace(/\bv\d+(?:\.\d+)*\b/g, " ")
		.replace(/\b\d+(?:\.\d+)*\b/g, " ");
	// Strip pure punctuation, whitespace, symbols, and digits.
	return s.replace(/[^\p{L}]+/gu, " ").trim();
}

interface Scenario {
	name: string;
	routes: readonly string[];
	expectedStatuses: Readonly<Record<string, number>>;
	result: PortalModelResult;
	v2: V2Model;
	allowed: readonly string[];
	customRender?: (route: string) => { status: number; body: string };
}

async function buildScenarios(): Promise<Scenario[]> {
	const kp = await generateThrowawayKeypair();
	const v1Fetcher = new FakeFetcher();
	v1Fetcher.setText(`releases/keys/${TEST_KEY_FILENAME}`, kp.pubKeyText);
	await seedProductChain(v1Fetcher, kp, "journal", "solstone-journal");
	await seedProductChain(v1Fetcher, kp, "linux", "solstone-linux");
	const v1 = await buildPortalModel(v1Fetcher, NOW_V1);
	if (!v1.ok) throw new Error("failed to build default v1 model");

	// Empty v1 timelines.
	const emptyFetcher = new FakeFetcher();
	emptyFetcher.setText(`releases/keys/${TEST_KEY_FILENAME}`, kp.pubKeyText);
	const v1Empty = await buildPortalModel(emptyFetcher, NOW_V1, {
		journal: [],
		linux: [],
	});
	if (!v1Empty.ok) throw new Error("failed to build empty v1 model");

	// Valid tip with fresh pointer (exercises trust.product.versionsummaryfresh).
	const validFreshFetcher = new FakeFetcher();
	validFreshFetcher.setText(
		`releases/keys/${TEST_KEY_FILENAME}`,
		kp.pubKeyText,
	);
	await seedProductChain(validFreshFetcher, kp, "linux", "solstone-linux", {
		versions: ["0.0.1"],
		pointerValidUntil: "2099-01-01T00:00:00Z",
	});
	const v1ValidFresh = await buildPortalModel(validFreshFetcher, NOW_V1, {
		journal: [],
		linux: ["0.0.1"],
	});
	if (!v1ValidFresh.ok) throw new Error("failed to build valid-fresh model");

	// Unavailable verification on v1 tip (exercises summarytipunavailable & versionsummaryunavailable).
	const v1UnavailableTip: PortalModelResult = {
		ok: true,
		model: {
			...v1ValidFresh.model,
			subjects: v1ValidFresh.model.subjects.map((sub) =>
				sub.product === "linux" && "timeline" in sub
					? {
							...sub,
							timeline: sub.timeline.map((item) =>
								item.kind === "entry"
									? {
											...item,
											axes: {
												...item.axes,
												verification: {
													state: "unavailable",
													reason:
														"could not run the verifier: SYNTH_UNAVAIL_REASON",
													checkedAt: "2026-06-01T00:00:00Z",
													provenance: {
														kind: "verifier",
														checkedAt: "2026-06-01T00:00:00Z",
													},
												},
											},
										}
									: item,
							),
						}
					: sub,
			),
		},
	};

	// Timeline with only a construction failure (exercises summaryfailed & summaryv1failed).
	const onlyFailFetcher = new FakeFetcher();
	onlyFailFetcher.setText(`releases/keys/${TEST_KEY_FILENAME}`, kp.pubKeyText);
	const v1OnlyFail = await buildPortalModel(onlyFailFetcher, NOW_V1, {
		journal: [],
		linux: ["0.0.2"],
	});
	if (!v1OnlyFail.ok) throw new Error("failed to build only-fail model");

	// Invalid tip with fresh pointer.
	const invalidTipFetcher = new FakeFetcher();
	invalidTipFetcher.setText(
		`releases/keys/${TEST_KEY_FILENAME}`,
		kp.pubKeyText,
	);
	await seedProductChain(invalidTipFetcher, kp, "linux", "solstone-linux", {
		versions: ["0.0.1"],
		pointerValidUntil: "2099-01-01T00:00:00Z",
	});
	invalidTipFetcher.setText(
		"releases/solstone-linux/v/0.0.1/ledger-entry.json.minisig",
		"untrusted comment: corrupted\nAAAAnotarealsignature",
	);
	const v1InvalidTip = await buildPortalModel(invalidTipFetcher, NOW_V1, {
		journal: [],
		linux: ["0.0.1"],
	});
	if (!v1InvalidTip.ok) throw new Error("failed to build invalid-tip model");

	// Pointer unavailable on tip.
	const ptrFailFetcher = new FakeFetcher();
	ptrFailFetcher.setText(`releases/keys/${TEST_KEY_FILENAME}`, kp.pubKeyText);
	await seedProductChain(ptrFailFetcher, kp, "linux", "solstone-linux", {
		versions: ["0.0.1"],
	});
	ptrFailFetcher.setText(
		"releases/solstone-linux/latest.json.minisig",
		"untrusted comment: corrupted\nAAAAnotarealsignature",
	);
	const v1PtrFail = await buildPortalModel(ptrFailFetcher, NOW_V1, {
		journal: [],
		linux: ["0.0.1"],
	});
	if (!v1PtrFail.ok) throw new Error("failed to build ptr-fail model");

	// Construction failures + rejected manifest + grouped links.
	const failFetcher = new FakeFetcher();
	failFetcher.setText(`releases/keys/${TEST_KEY_FILENAME}`, kp.pubKeyText);
	await seedProductChain(failFetcher, kp, "linux", "solstone-linux", {
		versions: ["0.0.1"],
		extraManifestNames: {
			"0.0.1": ["../evil.json", "extra-a.json", "extra-b.json"],
		},
	});
	const v1Mixed = await buildPortalModel(failFetcher, NOW_V1, {
		journal: [],
		linux: ["0.0.1", "0.0.2"],
	});
	if (!v1Mixed.ok) throw new Error("failed to build mixed v1 model");

	// Retired key + unavailable fingerprint reason (trust.diag.*).
	const v1RetiredKey: PortalModelResult = {
		ok: true,
		model: {
			...v1.model,
			keys: v1.model.keys.map((k) => ({
				...k,
				status: "retired",
				fingerprint: {
					status: "unavailable",
					reason: "could not parse minisign key id from the public-key file",
					provenance: { kind: "verifier", checkedAt: "2026-06-01T00:00:00Z" },
				},
			})),
		},
	};

	// Degraded (503).
	const degradedFetcher = new FakeFetcher();
	const v1Degraded = await buildPortalModel(degradedFetcher, NOW_V1);
	if (v1Degraded.ok) throw new Error("expected degraded model");
	const v1Degraded503: PortalModelResult = {
		ok: false,
		degraded: { ...v1Degraded.degraded, httpStatus: 503 },
	};

	// Collision (500).
	const colFetcher = new FakeFetcher();
	colFetcher.setText(`releases/keys/${TEST_KEY_FILENAME}`, kp.pubKeyText);
	await seedProductChain(colFetcher, kp, "journal", "solstone-journal", {
		versions: ["0.0.1"],
	});
	const v1Collision = await buildPortalModel(colFetcher, NOW_V1, {
		journal: ["0.0.1", "0.0.1"],
		linux: [],
	});

	// v2 state (a) partial + unbound.
	const fixA = await buildFixture({ buildAt: BUILD_AT, releases: [] });
	const v2StateA = await buildV2Model({
		...V2_BASE,
		rootBytes: fixA.rootBytes,
		now: NOW_V2,
		fetcher: fixtureFetcher(fixA.files),
		migrationFetcher: fixtureMigrationFetcher(fixA.legacyObjects),
	});
	const v2StateAUnbound = await buildV2Model({
		...V2_BASE,
		rootBytes: fixA.rootBytes,
		now: NOW_V2,
		fetcher: fixtureFetcher(fixA.files),
		migrationFetcher: fixtureMigrationFetcher(new Map()),
	});

	// v2 verified full (records across products, gap, failed signer, unmapped product, rejected artifact).
	const relBase = "https://updates.solstone.app/solstone-journal/release/2.0.1";
	const expGap = parseExpectation("solstone-journal@2.9.0:SYNTH_GAP_BASIS");
	if (!expGap) throw new Error("failed to parse synthetic expectation");
	const fixFull = await buildFixture({
		buildAt: BUILD_AT,
		releases: [
			{
				product: "solstone-journal",
				version: "2.0.1",
				artifacts: [
					{
						url: `${relBase}/solstone-journal-2.0.1-linux-x86_64.tar.gz`,
						length: 10,
						sha256: "a".repeat(64),
					},
					{
						url: `${relBase}/solstone-journal-2.0.1-macos-arm64.pkg`,
						length: 20,
						sha256: "b".repeat(64),
					},
					{
						url: `${relBase}/solstone-journal-2.0.1-windows-x86_64-setup.exe`,
						length: 30,
						sha256: "c".repeat(64),
					},
					{
						url: "https://evil.example/rejected-artifact.bin",
						length: 40,
						sha256: "d".repeat(64),
					},
				],
			},
			{
				product: "solstone-journal",
				version: "2.0.2",
				signer: "unknown",
			},
			{
				product: "solstone-linux",
				version: "2.0.0",
				artifacts: [
					{
						url: "https://updates.solstone.app/solstone-linux/release/2.0.0/app.tar.gz",
						length: 4,
						sha256: "e".repeat(64),
					},
				],
			},
			{
				product: "solstone-windows",
				version: "2.0.0",
				artifacts: [
					{
						url: "https://updates.solstone.app/solstone-windows/v/2.0.0/app.exe",
						length: 4,
						sha256: "1".repeat(64),
					},
				],
			},
			{
				product: "solstone-macos",
				version: "2.0.0",
				artifacts: [
					{
						url: "https://updates.solstone.app/solstone-macos/releases/v2.0.0/app.dmg",
						length: 4,
						sha256: "2".repeat(64),
					},
				],
			},
			{
				product: "solstone-tmux",
				version: "2.0.0",
				artifacts: [
					{
						url: "https://updates.solstone.app/solstone-tmux/release/2.0.0/app.tar.gz",
						length: 4,
						sha256: "3".repeat(64),
					},
				],
			},
			{
				product: "synth-unlisted-app",
				version: "0.1.0",
			},
		],
	});
	const v2Full = await buildV2Model({
		...V2_BASE,
		rootBytes: fixFull.rootBytes,
		now: NOW_V2,
		fetcher: fixtureFetcher(fixFull.files),
		migrationFetcher: fixtureMigrationFetcher(fixFull.legacyObjects),
		expectations: [expGap],
	});

	// v2 expired.
	const fixExpired = await buildFixture({
		buildAt: new Date("2026-08-01T00:00:00.000Z"),
		releases: [{ product: "solstone-journal", version: "2.0.0" }],
	});
	const v2Expired = await buildV2Model({
		...V2_BASE,
		rootBytes: fixExpired.rootBytes,
		now: NOW_V2,
		fetcher: fixtureFetcher(fixExpired.files),
	});

	// v2 tampered.
	const fixTampered = await buildFixture({
		buildAt: BUILD_AT,
		releases: [{ product: "solstone-journal", version: "2.0.0" }],
	});
	const v2Tampered = await buildV2Model({
		...V2_BASE,
		rootBytes: fixTampered.rootBytes,
		now: NOW_V2,
		fetcher: fixtureFetcher(fixTampered.files, {
			tamper: {
				path: "software/solstone-journal/2.0.0/release-record.json",
				mutate: flipLastByte,
			},
		}),
	});

	// v2 mixed app failures (unavailable before invalid on windows).
	const fixMixedApp = await buildFixture({
		buildAt: BUILD_AT,
		releases: [
			{ product: "solstone-windows", version: "2.0.1", signer: "unknown" },
		],
	});
	const rawMixedApp = await buildV2Model({
		...V2_BASE,
		rootBytes: fixMixedApp.rootBytes,
		now: NOW_V2,
		fetcher: fixtureFetcher(fixMixedApp.files),
		migrationFetcher: fixtureMigrationFetcher(fixMixedApp.legacyObjects),
	});
	if (rawMixedApp.state !== "verified") {
		throw new Error("expected verified rawMixedApp model");
	}
	const winInvalid = rawMixedApp.software.find(
		(s) => s.kind === "release" && s.slug === "windows",
	);
	if (!winInvalid || winInvalid.kind !== "release") {
		throw new Error("expected windows invalid record");
	}
	const v2MixedAppFailures: V2Model = {
		...rawMixedApp,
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

	// v2 failed journal release (no valid v2 record; exercises summarynovalidv2 + home/software failed v2).
	const fixFailedJournal = await buildFixture({
		buildAt: BUILD_AT,
		releases: [
			{ product: "solstone-journal", version: "2.0.1", signer: "unknown" },
		],
	});
	const v2FailedJournal = await buildV2Model({
		...V2_BASE,
		rootBytes: fixFailedJournal.rootBytes,
		now: NOW_V2,
		fetcher: fixtureFetcher(fixFailedJournal.files),
		migrationFetcher: fixtureMigrationFetcher(fixFailedJournal.legacyObjects),
	});

	const baseAllowed = [
		"SYNTH_UNAVAIL_REASON",
		"trust.solstone.app",
		"transparency.solstone.app",
		"solpbc.org",
		"github.com/solpbc/solstone-transparency/blob/main/protocol/tuf-root.json",
		"SYNTH_GAP_BASIS",
		"legacy-corpus",
		"synth-unlisted-app",
		"releases/solstone-linux/v/0.0.2/ledger-entry.json",
		"releases/keys/solpbc-transparency-1.pub",
		"../evil.json",
		"extra-a.json",
		"extra-b.json",
		"solstone-linux-0.0.1.rust-release-manifest.json",
		"solstone-linux-0.0.1.tar.gz",
		"solstone-journal-1.0.22.tar.gz",
		"solstone-journal-1.0.22.rust-release-manifest.json",
		"solstone-journal-1.0.12.tar.gz",
		"solstone-journal-1.0.12.rust-release-manifest.json",
		"solstone-journal-1.0.22.proof.json",
		"solstone-linux-0.0.1.proof.json",
		"solstone-linux-1.0.2.tar.gz",
		"solstone-linux-1.0.2.rust-release-manifest.json",
		"solstone-linux-1.0.2.proof.json",
		"untrusted comment: minisign public key",
		"RWQ",
		"example-0.0.1.tar.gz",
		"example-0.0.1.rust-release-manifest.json",
		"solstone-journal-2.0.1-linux-x86_64.tar.gz",
		"solstone-journal-2.0.1-macos-arm64.pkg",
		"solstone-journal-2.0.1-windows-x86_64-setup.exe",
		"app.tar.gz",
		"app.exe",
		"app.dmg",
		"rejected-artifact.bin",
		"evil.example",
		...SYNTHETIC_DOES_PROVE,
		...SYNTHETIC_DOES_NOT_PROVE,
	];

	// Collect dynamic fixture key/public key text snippets for /keys/ pages.
	const keyTextFirstLine = (v1.model.keys[0]?.publicKeyText ?? "").split("\n");
	const keyFingerprint =
		v1.model.keys[0]?.fingerprint.status === "known"
			? [v1.model.keys[0].fingerprint.value]
			: [];
	const keyAllowed = [
		...baseAllowed,
		...keyFingerprint,
		...keyTextFirstLine.map((l) => l.trim()).filter(Boolean),
	];
	const v1RecordNames = [
		...v1.model.subjects.flatMap((s) =>
			"timeline" in s
				? s.timeline.flatMap((item) =>
						item.kind === "entry"
							? [
									...item.artifacts.map((a) => a.ref.name),
									...item.manifests.map((m) => m.ref.name),
									...item.proofs.map((p) => p.ref.name),
								]
							: [],
					)
				: [],
		),
	];
	const allAllowed = [...new Set([...keyAllowed, ...v1RecordNames])];

	const validRecord =
		v2Full.state === "verified"
			? v2Full.software.find(
					(s) =>
						s.kind === "release" &&
						s.slug === "journal" &&
						s.version === "2.0.1",
				)
			: undefined;
	if (!validRecord || validRecord.kind !== "release") {
		throw new Error("expected synthetic valid journal 2.0.1 record");
	}
	const unmappedRecord =
		v2Full.state === "verified"
			? v2Full.software.find(
					(s) => s.kind === "release" && s.slug === undefined,
				)
			: undefined;
	if (!unmappedRecord || unmappedRecord.kind !== "release") {
		throw new Error("expected synthetic unmapped release record");
	}

	return [
		{
			name: "v1-only",
			routes: [
				"/",
				"/software/",
				"/software/journal/",
				"/software/linux/",
				"/software/windows/",
				"/software/macos/",
				"/software/tmux/",
				"/software/journal/1.0.22/",
				"/software/journal/1.0.12/",
				"/software/linux/1.0.2/",
				"/verify/",
				"/keys/",
				"/about/",
				"/whitepapers/",
				"/nope-not-a-route/",
				"/software/journal/9.9.9/",
				"/de/",
				"/de/software/journal/",
				"/de/software/journal/1.0.22/",
				"/de/verify/",
				"/de/keys/",
				"/de/about/",
				"/de/whitepapers/",
				"/de/nope-not-a-route/",
				"/de/software/journal/9.9.9/",
				"/en/",
			],
			expectedStatuses: {
				"/nope-not-a-route/": 404,
				"/software/journal/9.9.9/": 404,
				"/de/nope-not-a-route/": 404,
				"/de/software/journal/9.9.9/": 404,
			},
			result: v1,
			v2: ABSENT_NO_PIN,
			allowed: allAllowed,
		},
		{
			name: "v1-empty-timelines",
			routes: ["/", "/software/", "/software/journal/", "/software/linux/"],
			expectedStatuses: {},
			result: v1Empty,
			v2: ABSENT_NO_PIN,
			allowed: allAllowed,
		},
		{
			name: "v1-tip-valid-fresh",
			routes: ["/software/linux/", "/software/linux/0.0.1/"],
			expectedStatuses: {},
			result: v1ValidFresh,
			v2: ABSENT_NO_PIN,
			allowed: allAllowed,
		},
		{
			name: "v1-tip-unavailable",
			routes: ["/", "/software/", "/software/linux/", "/software/linux/0.0.1/"],
			expectedStatuses: {},
			result: v1UnavailableTip,
			v2: ABSENT_NO_PIN,
			allowed: allAllowed,
		},
		{
			name: "v1-only-failure",
			routes: ["/", "/software/", "/software/linux/"],
			expectedStatuses: {},
			result: v1OnlyFail,
			v2: ABSENT_NO_PIN,
			allowed: allAllowed,
		},
		{
			name: "v1-only-failure-with-v2",
			routes: ["/", "/software/", "/software/linux/"],
			expectedStatuses: {},
			result: v1OnlyFail,
			v2: v2StateA,
			allowed: allAllowed,
		},
		{
			name: "v1-empty-with-v2-unverified",
			routes: ["/", "/software/", "/software/journal/"],
			expectedStatuses: {},
			result: v1Empty,
			v2: v2Expired,
			allowed: allAllowed,
		},
		{
			name: "v1-empty-with-v2-failed-journal",
			routes: [
				"/",
				"/software/",
				"/software/journal/",
				"/software/journal/2.0.1/",
			],
			expectedStatuses: {},
			result: v1Empty,
			v2: v2FailedJournal,
			allowed: allAllowed,
		},
		{
			name: "v1-tip-valid-with-v2-failed-journal",
			routes: [
				"/",
				"/software/",
				"/software/journal/",
				"/software/journal/2.0.1/",
			],
			expectedStatuses: {},
			result: v1,
			v2: v2FailedJournal,
			allowed: allAllowed,
		},
		{
			name: "v1-tip-invalid-and-fresh",
			routes: ["/", "/software/", "/software/linux/", "/software/linux/0.0.1/"],
			expectedStatuses: {},
			result: v1InvalidTip,
			v2: ABSENT_NO_PIN,
			allowed: allAllowed,
		},
		{
			name: "v1-tip-pointer-unavailable",
			routes: ["/software/linux/", "/software/linux/0.0.1/"],
			expectedStatuses: {},
			result: v1PtrFail,
			v2: ABSENT_NO_PIN,
			allowed: allAllowed,
		},
		{
			name: "v1-construction-failure-and-links",
			routes: [
				"/",
				"/software/",
				"/software/linux/",
				"/software/linux/0.0.1/",
				"/software/linux/0.0.2/",
			],
			expectedStatuses: {},
			result: v1Mixed,
			v2: ABSENT_NO_PIN,
			allowed: allAllowed,
		},
		{
			name: "v1-key-retired-and-bad-fingerprint",
			routes: ["/keys/"],
			expectedStatuses: {},
			result: v1RetiredKey,
			v2: ABSENT_NO_PIN,
			allowed: allAllowed,
		},
		{
			name: "v1-degraded-503",
			routes: ["/", "/de/"],
			expectedStatuses: { "/": 503, "/de/": 503 },
			result: v1Degraded503,
			v2: ABSENT_NO_PIN,
			allowed: allAllowed,
		},
		{
			name: "v1-collision-500",
			routes: ["/", "/software/journal/0.0.1/", "/de/"],
			expectedStatuses: {
				"/": 500,
				"/software/journal/0.0.1/": 500,
				"/de/": 500,
			},
			result: v1Collision,
			v2: ABSENT_NO_PIN,
			// Raw route-slug collision fields come from the synthetic journal product id.
			allowed: [...allAllowed, "journal"],
		},
		{
			name: "v2-state-a-partial",
			routes: [
				"/",
				"/software/",
				"/software/journal/",
				"/software/windows/",
				"/verify/",
				"/keys/",
				"/about/",
				"/whitepapers/",
			],
			expectedStatuses: {},
			result: v1,
			v2: v2StateA,
			allowed: allAllowed,
		},
		{
			name: "v2-state-a-unbound",
			routes: ["/"],
			expectedStatuses: {},
			result: v1,
			v2: v2StateAUnbound,
			allowed: allAllowed,
		},
		{
			name: "v2-verified-full",
			routes: [
				"/",
				"/software/",
				"/software/journal/",
				"/software/journal/2.0.1/",
				"/software/journal/2.0.2/",
				"/software/journal/1.0.22/",
				"/software/linux/",
				"/software/windows/",
				"/software/macos/",
				"/software/tmux/",
				"/software/tmux/2.0.0/",
				"/verify/",
				"/keys/",
				"/about/",
				"/whitepapers/",
				"/de/",
				"/de/software/",
				"/de/software/journal/2.0.1/",
				"/de/software/windows/",
				"/de/verify/",
				"/de/keys/",
			],
			expectedStatuses: {},
			result: v1,
			v2: v2Full,
			allowed: allAllowed,
		},
		{
			name: "v2-record-with-unverified-register",
			routes: [
				"/software/journal/2.0.1/",
				"/software/synth-unlisted-app/0.1.0/",
				"/software/journal/2.0.1/absent",
			],
			expectedStatuses: {},
			result: v1,
			v2: v2Expired,
			allowed: allAllowed,
			customRender: (route) => {
				if (route === "/software/synth-unlisted-app/0.1.0/") {
					return {
						status: 200,
						body: renderV2Version(v1.model, v2Expired, unmappedRecord, {
							barePath: route,
							canonicalPath: route,
							explicit: false,
							indexable: true,
							linkPrefix: "",
						}),
					};
				}
				if (route === "/software/journal/2.0.1/absent") {
					return {
						status: 200,
						body: renderV2Version(v1.model, ABSENT_NO_PIN, validRecord, {
							barePath: "/software/journal/2.0.1/",
							canonicalPath: "/software/journal/2.0.1/",
							explicit: false,
							indexable: true,
							linkPrefix: "",
						}),
					};
				}
				return {
					status: 200,
					body: renderV2Version(v1.model, v2Expired, validRecord, {
						barePath: route,
						canonicalPath: route,
						explicit: false,
						indexable: true,
						linkPrefix: "",
					}),
				};
			},
		},
		{
			name: "v2-expired",
			routes: [
				"/",
				"/software/",
				"/software/journal/",
				"/software/windows/",
				"/software/macos/",
				"/software/tmux/",
				"/verify/",
				"/keys/",
			],
			expectedStatuses: {},
			result: v1,
			v2: v2Expired,
			allowed: allAllowed,
		},
		{
			name: "v2-unverified-tampered",
			routes: ["/", "/software/", "/software/windows/"],
			expectedStatuses: {},
			result: v1,
			v2: v2Tampered,
			allowed: allAllowed,
		},
		{
			name: "v2-app-mixed-failures",
			routes: [
				"/",
				"/software/",
				"/software/windows/",
				"/software/windows/2.0.0/",
				"/software/windows/2.0.1/",
			],
			expectedStatuses: {},
			result: v1,
			v2: v2MixedAppFailures,
			allowed: allAllowed,
		},
	];
}

interface Finding {
	scenario: string;
	route: string;
	source: ExtractedSlot["source"];
	kind: "bracket" | "unbracketed";
	raw: string;
	leftover: string;
}

const args = parseArgs(process.argv.slice(2));
const beforeHash = digestDir(GENERATED_DIR);
const setup = buildPseudoSetup();
const selfTest = runCatalogSelfTest(setup);
const scenarios = await buildScenarios();

const findings: Finding[] = [];
let routeCount = 0;

if (args.dumpHtml) {
	mkdirSync(join(args.dumpHtml, "static"), { recursive: true });
	writeFileSync(join(args.dumpHtml, "static/portal.css"), PORTAL_CSS);
	for (const name of readdirSync(join(REPO_ROOT, "public/static"))) {
		const src = join(REPO_ROOT, "public/static", name);
		if (statSync(src).isFile()) {
			writeFileSync(join(args.dumpHtml, "static", name), readFileSync(src));
		}
	}
}

for (const scenario of scenarios) {
	for (const route of scenario.routes) {
		const expectedStatus = scenario.expectedStatuses[route] ?? 200;
		const res = withLocale(
			"de",
			() =>
				scenario.customRender
					? scenario.customRender(route)
					: handle(route, scenario.result, scenario.v2, {
							acceptLanguage: "de",
						}),
			setup.runtime,
		);
		if (res.status !== expectedStatus) {
			throw new Error(
				`${scenario.name} ${route}: expected HTTP ${expectedStatus}, got ${res.status}`,
			);
		}
		routeCount += 1;

		if (args.dumpHtml) {
			const safeRoute =
				route === "/"
					? "index"
					: route.replace(/^\/|\/$/g, "").replace(/\//g, "__");
			const outFile = join(
				args.dumpHtml,
				`${scenario.name}--${safeRoute}.html`,
			);
			mkdirSync(dirname(outFile), { recursive: true });
			writeFileSync(outFile, res.body);
		}

		const isAboutRoute = route === "/about/" || route.endsWith("/about/");
		const isVerifyRoute = route === "/verify/" || route.endsWith("/verify/");
		const isVersionRoute =
			/^\/(?:[a-z]{2}(?:-[A-Za-z0-9]+)?\/)?software\/[^/]+\/[^/]+\/?$/.test(
				route,
			);
		// Dates on /whitepapers/ are formatted for the locale, not catalogued.
		const paperDays = route.endsWith("/whitepapers/")
			? withLocale("de", () =>
					WHITEPAPER_VERSIONS.flatMap((v) => [v.describes, v.published]).map(
						localDay,
					),
				)
			: [];
		const slots = extractVisibleSlots(res.body);
		for (const slot of slots) {
			const bracketErr = checkBalancedBrackets(slot.value);
			if (bracketErr) {
				findings.push({
					scenario: scenario.name,
					route,
					source: slot.source,
					kind: "bracket",
					raw: slot.value,
					leftover: bracketErr,
				});
				continue;
			}
			const leftover = scrubAllowed(
				slot.value,
				slot,
				setup,
				[...scenario.allowed, ...paperDays],
				isAboutRoute,
				isVerifyRoute,
				isVersionRoute,
			);
			if (leftover.length > 0) {
				findings.push({
					scenario: scenario.name,
					route,
					source: slot.source,
					kind: "unbracketed",
					raw: slot.value,
					leftover,
				});
			}
		}
	}
}

const afterHash = digestDir(GENERATED_DIR);
if (beforeHash !== afterHash) {
	throw new Error("i18n/generated/ changed during pseudo-locale run");
}
if (scenarios.length < 22) {
	throw new Error(`expected at least 22 scenarios, got ${scenarios.length}`);
}

const summary = {
	messagesTotal: MESSAGE_IDS.length,
	messagesTransformed: setup.transformedCount,
	lockedDiagCount: setup.diagCount,
	selfTestMessages: selfTest.messagesChecked,
	selfTestVariants: selfTest.variantChecks,
	scenarios: scenarios.length,
	routes: routeCount,
	findingsCount: findings.length,
	generatedDirSha256: afterHash,
	findings,
};

if (args.jsonOut) {
	mkdirSync(dirname(args.jsonOut), { recursive: true });
	writeFileSync(args.jsonOut, `${JSON.stringify(summary, null, 2)}\n`);
}

console.log(
	`pseudo-locale en-XA: messages=${summary.messagesTotal} transformed=${summary.messagesTransformed} locked_diag=${summary.lockedDiagCount} self_test=${summary.selfTestMessages}/${summary.selfTestVariants} scenarios=${summary.scenarios} routes=${summary.routes} findings=${summary.findingsCount} generated_sha256=${afterHash.slice(0, 12)}`,
);
for (const f of findings.slice(0, 100)) {
	console.log(
		`  [${f.kind}] ${f.scenario} ${f.route} (${f.source}): leftover="${f.leftover}" raw="${f.raw.slice(0, 120)}"`,
	);
}
if (findings.length > 100) {
	console.log(`  ... (${findings.length - 100} more findings)`);
}

if (args.strict && findings.length > 0) {
	process.exit(1);
}
