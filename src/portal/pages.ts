// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import {
	SOURCE_LOCALE,
	currentLocale,
	hreflangFor,
	htmlLang,
	localeAutonym,
	localeDir,
	localeSlug,
	orderedPackagedLocales,
	resolveCatalogText,
	t,
} from "../../i18n/lookup";

/**
 * Per-route HTML renderers for the portal. No JavaScript ships; CSS is
 * served from the model-independent /static/portal.css route. No
 * third-party URLs except already-allowlisted evidence links and sol pbc's
 * own witness page.
 *
 * Two models feed every page: the v1 register (`PortalModel`) and the v2
 * register view (`V2Model`). When the v2 model is `absent` every renderer
 * produces exactly the Wave 1 page; the v2 branches below are reached only
 * when a pinned v2 root exists, so nothing on the live portal can say a v2
 * root exists before one does.
 */

import {
	PRODUCT_GAP_NOTE,
	VERSION_PLAIN_SUMMARY,
	aboutReadableBody,
	footerOwnershipLine,
	homeHeroExplainer,
	homePublicationDeclaration,
	homeRegisterSummaryLead,
	homeRegisterSummaryRow,
	keysRoleStatement,
	notFoundGeneric,
	notFoundVersionShaped,
	productDoesNotProve,
	productDoesProve,
	productPlainSummary,
	softwareCoverageCaveat,
	softwareIndexLead,
	verifyMethodIntro,
	verifyOutcomeFail,
	verifyOutcomePass,
	verifyOutcomeUnreachable,
	versionDoesNotProve,
	versionDoesProve,
	windowsAbsenceExplainer,
} from "../legacy/copy";
import { aboutUrl, validateRawLink } from "../legacy/rawlink";
import type {
	ArtifactRef,
	AxisBlock,
	EntryRecord,
	EvidenceLinkStatus,
	GapRecord,
	ModelConstructionFailure,
	ModelDegraded,
	PortalModel,
	ProductSlug,
	SubjectModel,
	TimelineEntry,
} from "../legacy/types";
import {
	APP_PAGE_SCOPE_LINE,
	HOME_PUBLICATION_DECLARATION_A_PARTIAL,
	HOME_PUBLICATION_DECLARATION_B,
	HOME_REGISTER_SUMMARY_ROW_V1_CLOSED,
	HOME_REGISTER_SUMMARY_ROW_V1_CLOSED_UNCHECKED,
	HOME_REGISTER_SUMMARY_ROW_V2,
	JOURNAL_PLATFORMS_LINE,
	KEYS_V2_ROOT_INTRO,
	KEYS_V2_ROOT_INTRO_SINGLE,
	LEGACY_BINDING_BOUND,
	LEGACY_BINDING_NOT_VERIFIED,
	LEGACY_BINDING_PARTIAL,
	PRODUCT_EXPECTED_GAP,
	PRODUCT_GAP_NOTE_V1_TO_V2,
	PRODUCT_NO_V1_SUMMARY_B,
	PRODUCT_PLAIN_SUMMARY_A,
	PRODUCT_PLAIN_SUMMARY_B,
	PRODUCT_RECORD_FAILED,
	PRODUCT_RECORD_UNAVAILABLE,
	SOFTWARE_UNMAPPED_PRODUCTS,
	V2_EXPIRED,
	V2_UNVERIFIED,
	VERSION_PLAIN_SUMMARY_V1_CLOSED,
	VERSION_PLAIN_SUMMARY_V2,
	aboutReadableBodyLead,
	appsSeparateLine,
	axisPublicationA,
	axisPublicationB,
	homePublicationDeclarationA,
	homePublicationDeclarationAUnbound,
	homePublicationDeclarationUnverified,
	keysV1RoleStatementA,
	keysV1Status,
	keysWitnessLead,
	softwareCoverageCaveatB,
	verifyMethodIntroV2,
	verifyMethodIntroV3,
	verifyOutcomeV2Accepted,
	verifyOutcomeV2CouldNotRun,
	verifyOutcomeV2Rejected,
	verifyOutcomeV3Accepted,
	verifyOutcomeV3CouldNotRun,
	verifyOutcomeV3Rejected,
	verifyTwoMethodsLead,
	versionRecordClaimsLead,
	windowsAbsenceExplainerStateA,
} from "../v2view/copy";
import {
	type V2Model,
	type V2ReleaseRecord,
	type V2SoftwareEntry,
	type V2UnverifiedModel,
	type V2VerifiedModel,
	slugForProduct,
} from "../v2view/types";
import { htmlCatalog, substituteCopy } from "./copyfill";
import { escapeHtml, trustedText, untrustedText } from "./escape";
import {
	type EvidenceRow,
	type PublicationOverride,
	type StateTone,
	axisBlock,
	declaration,
	evidenceTable,
	kindTag,
	stateSpan,
	v2AxisBlock,
} from "./primitives";
import { STYLESHEET_PATH, versionPath } from "./routes";
import {
	VERSION_SUMMARY_NOT_TIME_BOUND,
	VERSION_SUMMARY_NOT_TIME_BOUND_V2,
	VERSION_SUMMARY_UNAVAILABLE,
	headingRecordClaims,
	headingV1DoesNotProve,
	headingV1Key,
	headingV1Method,
	headingV1Proves,
	headingV1TimelineClosed,
	headingV2Method,
	headingV2Records,
	headingV2Root,
	headingV3Method,
	headingWitnessLines,
	keysPageTitleV2,
	productDisplay,
	readerReason,
	softwareScopeLine,
	stateCouldNotBeChecked,
	stateDidNotVerify,
	stateNoRecordYet,
	stateV2NotChecked,
	v1RecordTag,
	v2RecordTag,
	verifyCommand,
	verifyLeadIn,
	verifyReleaseCommand,
	verifyReleaseRecordCommand,
	verifyV2Command,
	verifyV2LeadIn,
	verifyV3LeadIn,
	windowsOneFact,
} from "./vocab";
import {
	WHITEPAPER_PATH,
	WHITEPAPER_VERSIONS,
	localDay,
	whitepaperVersionPath,
} from "./whitepapers";

export interface PageContext {
	readonly barePath: string;
	readonly canonicalPath: string;
	readonly explicit: boolean;
	readonly indexable: boolean;
	readonly linkPrefix: string;
}

const PORTAL_ORIGIN = "https://trust.solstone.app";

function portalHref(path: string, linkPrefix: string): string {
	return linkPrefix === "" ? path : `${linkPrefix}${path}`;
}

function renderHreflangLinks(ctx: PageContext): string {
	if (!ctx.indexable) return "";
	const packaged = orderedPackagedLocales();
	if (packaged.length <= 1) return "";
	if (ctx.explicit && currentLocale() === SOURCE_LOCALE) return "";
	const bareUrl = `${PORTAL_ORIGIN}${escapeHtml(ctx.barePath)}`;
	const lines = [
		`<link rel="alternate" hreflang="x-default" href="${bareUrl}">`,
	];
	for (const loc of packaged) {
		const altPath =
			loc === SOURCE_LOCALE
				? ctx.barePath
				: `/${localeSlug(loc)}${ctx.barePath}`;
		lines.push(
			`<link rel="alternate" hreflang="${escapeHtml(hreflangFor(loc))}" href="${PORTAL_ORIGIN}${escapeHtml(altPath)}">`,
		);
	}
	return `\n${lines.join("\n")}`;
}

const PICKER_LOCALE_ORDER: readonly string[] = [
	"en-US",
	"id",
	"de",
	"es-419",
	"fr",
	"it",
	"pt-BR",
	"vi",
	"mr",
	"hi",
	"te",
	"th",
	"my",
	"zh-Hans",
	"ja",
	"ko",
];

const PICKER_GLOBE_SVG =
	'<svg class="lang-picker-globe" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true" focusable="false"><circle cx="12" cy="12" r="8.5"/><path d="M3.5 12h17M12 3.5c2.4 2.3 3.7 5.4 3.7 8.5S14.4 18.2 12 20.5C9.6 18.2 8.3 15.1 8.3 12S9.6 5.8 12 3.5Z"/></svg>';

function pickerDisplayOrder(packaged: readonly string[]): string[] {
	const rank = new Map(PICKER_LOCALE_ORDER.map((loc, idx) => [loc, idx]));
	return [...new Set(packaged)].sort((a, b) => {
		const ra = rank.get(a) ?? PICKER_LOCALE_ORDER.length;
		const rb = rank.get(b) ?? PICKER_LOCALE_ORDER.length;
		return ra !== rb ? ra - rb : a.localeCompare(b, "en");
	});
}

function renderLanguagePicker(ctx: PageContext): string {
	const packaged = pickerDisplayOrder(orderedPackagedLocales());
	if (packaged.length <= 1) return "";
	const active = currentLocale();
	const activeLang = htmlLang(active);
	const activeName = localeAutonym(active);
	const targetBare = ctx.indexable ? ctx.barePath : "/";
	const items: string[] = [];
	if (ctx.explicit) {
		items.push(
			`<li class="lang-picker-auto"><a href="${escapeHtml(targetBare)}" hreflang="x-default">${trustedText(t("trust.picker.browser"))}</a></li>`,
		);
	}
	for (const loc of packaged) {
		const slug = localeSlug(loc);
		const target = `/${slug}${targetBare}`;
		const lang = htmlLang(loc);
		const hlang = hreflangFor(loc);
		const name = localeAutonym(loc);
		const current = loc === active ? ` aria-current="true"` : "";
		items.push(
			`<li><a href="${escapeHtml(target)}" lang="${escapeHtml(lang)}" hreflang="${escapeHtml(hlang)}"${current}>${trustedText(name)}</a></li>`,
		);
	}
	const summaryLabel = t("trust.picker.current", { language: activeName });
	const navLabel = t("trust.picker.label");
	return `\n<details class="lang-picker"><summary aria-label="${escapeHtml(summaryLabel)}">${PICKER_GLOBE_SVG}<span lang="${escapeHtml(activeLang)}">${trustedText(activeName)}</span></summary><nav aria-label="${escapeHtml(navLabel)}"><ul>${items.join("")}</ul></nav></details>`;
}

type NavCurrent = "home" | "software" | "verify" | "keys" | "about" | "none";

function navLink(
	href: string,
	label: string,
	section: "home" | "software" | "verify" | "keys",
	current: NavCurrent,
): string {
	let aria = "";
	if (section === "home" && current === "home") aria = ` aria-current="page"`;
	else if (section !== "home" && current === section)
		aria = ` aria-current="true"`;
	return `<a href="${escapeHtml(href)}"${aria}>${trustedText(label)}</a>`;
}

function verificationTone(
	state: "valid" | "invalid" | "unavailable",
): StateTone {
	if (state === "valid") return "success";
	if (state === "invalid") return "danger";
	return "warn";
}

function verificationStateLabel(
	state: "valid" | "invalid" | "unavailable",
): string {
	if (state === "valid") return t("trust.page.valid");
	if (state === "invalid") return stateDidNotVerify();
	return stateCouldNotBeChecked();
}

function shell(args: {
	title: string;
	current: NavCurrent;
	ctx: PageContext;
	breadcrumbs?: { href?: string; label: string }[];
	main: string;
}): string {
	const { ctx } = args;
	const href = (p: string) => portalHref(p, ctx.linkPrefix);
	const crumbs =
		args.breadcrumbs && args.breadcrumbs.length > 0
			? `<nav class="breadcrumbs" aria-label="${escapeHtml(t("trust.page.breadcrumb"))}"><ol>${args.breadcrumbs
					.map((c, i) => {
						const last = i === (args.breadcrumbs?.length ?? 0) - 1;
						if (last) {
							return `<li><span aria-current="page">${trustedText(c.label)}</span></li>`;
						}
						if (c.href === undefined) {
							return `<li><span>${trustedText(c.label)}</span></li>`;
						}
						const target = href(c.href);
						return `<li><a href="${escapeHtml(target)}">${trustedText(c.label)}</a></li>`;
					})
					.join("")}</ol></nav>`
			: "";
	const alternates = renderHreflangLinks(ctx);
	const picker = renderLanguagePicker(ctx);
	return `<!DOCTYPE html>
<html lang="${escapeHtml(htmlLang())}" dir="${localeDir()}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>${trustedText(args.title)}</title>
<link rel="icon" href="/static/mark.svg" type="image/svg+xml">
<link rel="stylesheet" href="${STYLESHEET_PATH}">
<link rel="canonical" href="${PORTAL_ORIGIN}${escapeHtml(ctx.canonicalPath)}">${alternates}
</head>
<body>
<a href="#main" class="skip-link">${trustedText(t("trust.page.skiptocontent"))}</a>
<header class="shell-header">
<div class="shell-header__inner">
<a class="lockup" href="${escapeHtml(href("/"))}">${trustedText(t("trust.page.trustsolstoneapp"))}</a>
<nav class="primary-nav" aria-label="${escapeHtml(t("trust.page.mainnavigation"))}">
${navLink(href("/"), t("trust.page.home"), "home", args.current)}
${navLink(href("/software/"), t("trust.page.software"), "software", args.current)}
${navLink(href("/verify/"), t("trust.page.verify"), "verify", args.current)}
${navLink(href("/keys/"), t("trust.page.keys"), "keys", args.current)}
</nav>
</div>
</header>
${crumbs}
<main id="main">${args.main}</main>
<footer class="shell-footer">
<div class="inner">
<div>${trustedText(footerOwnershipLine())}</div>
<nav aria-label="${escapeHtml(t("trust.page.footer"))}"><ul>
<li><a href="${escapeHtml(href("/software/"))}">${trustedText(t("trust.page.software"))}</a></li>
<li><a href="${escapeHtml(href("/verify/"))}">${trustedText(t("trust.page.verify"))}</a></li>
<li><a href="${escapeHtml(href("/keys/"))}">${trustedText(t("trust.page.keys"))}</a></li>
<li><a href="${escapeHtml(href("/about/"))}">${trustedText(t("trust.page.aboutthisregister"))}</a></li>
<li><a href="https://transparency.solstone.app/">${trustedText(t("trust.page.rawevidence"))}</a></li>
</ul></nav>${picker}
</div>
</footer>
</body>
</html>`;
}

// ---- v2 model helpers ------------------------------------------------------

function v2Known(v2: V2Model): v2 is V2VerifiedModel | V2UnverifiedModel {
	return v2.state !== "absent";
}

/** Valid v2 release records for a portal slug, in builder order (product, then numeric version). */
function v2ValidReleases(v2: V2Model, slug: ProductSlug): V2ReleaseRecord[] {
	if (v2.state !== "verified") return [];
	return v2.software.filter(
		(s): s is V2ReleaseRecord =>
			s.kind === "release" &&
			s.slug === slug &&
			s.verification.state === "valid",
	);
}

function v2EntriesFor(v2: V2Model, slug: ProductSlug): V2SoftwareEntry[] {
	if (v2.state !== "verified") return [];
	return v2.software.filter((s) => s.slug === slug);
}

interface AppRecordStatus {
	readonly kind: "register" | "verifier";
	readonly tone: StateTone;
	readonly label: string;
}

function appRecordStatus(v2: V2Model, slug: ProductSlug): AppRecordStatus {
	if (v2.state === "absent") {
		return {
			kind: "register",
			tone: "neutral",
			label: t("trust.page.norecordsinthisregister"),
		};
	}
	if (v2.state === "unverified") {
		return {
			kind: "verifier",
			tone: "warn",
			label: stateCouldNotBeChecked(),
		};
	}
	const entries = v2EntriesFor(v2, slug);
	const releases = entries.filter(
		(entry): entry is V2ReleaseRecord => entry.kind === "release",
	);
	if (releases.some((r) => r.verification.state === "invalid")) {
		return {
			kind: "verifier",
			tone: "danger",
			label: stateDidNotVerify(),
		};
	}
	if (releases.some((r) => r.verification.state === "unavailable")) {
		return {
			kind: "verifier",
			tone: "warn",
			label: stateCouldNotBeChecked(),
		};
	}
	return {
		kind: "register",
		tone: "neutral",
		label:
			entries.length > 0
				? t("trust.page.expectedrecordmissing")
				: t("trust.page.norecordsinthisregister"),
	};
}

function latestV2(v2: V2Model, slug: ProductSlug): V2ReleaseRecord | undefined {
	const valid = v2ValidReleases(v2, slug);
	return valid[valid.length - 1];
}

function anyValidV2(v2: V2Model): boolean {
	return (
		v2.state === "verified" &&
		v2.software.some(
			(s) => s.kind === "release" && s.verification.state === "valid",
		)
	);
}

/** The earliest-issued valid record: the one the state (b) declaration names as "the first". */
function firstValidV2(v2: V2Model): V2ReleaseRecord | undefined {
	if (v2.state !== "verified") return undefined;
	const valid = v2.software.filter(
		(s): s is V2ReleaseRecord =>
			s.kind === "release" && s.verification.state === "valid",
	);
	return [...valid].sort((a, b) => a.issuedAt.localeCompare(b.issuedAt))[0];
}

function displayFor(record: {
	slug: ProductSlug | undefined;
	product: string;
}): string {
	return record.slug === undefined
		? record.product
		: productDisplay(record.slug);
}

/**
 * How the publication axis reads for one subject once a v2 root is known.
 * Undefined keeps the v1 `paused` row. The axis answers "is sol pbc
 * publishing records for THIS subject right now?", so the register-wide
 * state (b) declaration is never rendered as a per-subject fact: a subject
 * without a v2 record reads "no record yet" while another has one.
 */
function publicationOverride(
	v2: V2Model,
	slug?: ProductSlug,
): PublicationOverride | undefined {
	if (v2.state === "absent") return undefined;
	if (v2.state === "unverified") {
		return {
			kind: "verifier",
			label: stateV2NotChecked(),
			tone: "warn",
			basis: unverifiedReason(v2),
		};
	}
	if (!anyValidV2(v2)) {
		return {
			kind: "declaration",
			label: axisPublicationA(),
			tone: "neutral",
		};
	}
	if (slug !== undefined && latestV2(v2, slug) === undefined) {
		return {
			kind: "declaration",
			label: stateNoRecordYet(),
			tone: "neutral",
		};
	}
	return { kind: "declaration", label: axisPublicationB(), tone: "neutral" };
}

/** The verifier's reason in reader words; the reason code stays in the model. */
function unverifiedReason(v2: V2UnverifiedModel): string {
	return readerReason(v2.failure.reason);
}

/** The verifier's own report about a repository that did not verify; rendered wherever the v2 register would otherwise appear. */
function unverifiedCallout(v2: V2UnverifiedModel): string {
	const unverified = substituteCopy(V2_UNVERIFIED, {
		reason: unverifiedReason(v2),
	});
	const expired =
		v2.freshness === undefined
			? ""
			: `<p>${substituteCopy(V2_EXPIRED, { date: v2.freshness.expiredAt })}</p>`;
	return `<div class="declaration state-warn">${kindTag("verifier")}<p>${unverified}</p>${expired}</div>`;
}

/** The products a legacy binding covers, as display names for `{products}`. */
function boundProducts(v2: V2VerifiedModel): string {
	if (v2.legacy.state !== "bound") return "";
	const names = v2.legacy.products.map((p) => {
		const slug = slugForProduct(p.product);
		return slug === undefined ? p.product : productDisplay(slug);
	});
	return andList(names);
}

function andList(words: readonly string[]): string {
	const [first, ...rest] = words;
	if (first === undefined) return "";
	if (rest.length === 0) return first;
	const last = rest[rest.length - 1];
	if (last === undefined) return first;
	let head = first;
	for (const item of rest.slice(0, -1)) {
		head = t("trust.page.namesitem", { head, tail: item });
	}
	return t("trust.page.namespair", { first: head, last });
}

/** File-name platform tokens in reading order, with their catalog message ids. */
const PLATFORM_WORD_IDS = [
	["macos", "trust.page.mac"],
	["windows", "trust.page.windows"],
	["linux", "trust.page.linux"],
] as const;

/**
 * The platforms a record's files are named for (`…-macos-…`, `…-windows-…`,
 * `…-linux-…`), read from the signed artifact list. A file with no platform
 * in its name adds nothing; a record with none yields an empty list.
 */
export function recordPlatforms(record: V2ReleaseRecord): string[] {
	const prefix = `solstone-journal-${record.version}-`;
	const found = new Set<string>();
	for (const a of record.artifacts) {
		const name = a.url.slice(a.url.lastIndexOf("/") + 1);
		if (!name.startsWith(prefix)) continue;
		const m =
			/^(macos-arm64|linux-(?:aarch64|x86_64))\.tar\.gz$|^(windows-(?:aarch64|x86_64))-setup\.exe$/.exec(
				name.slice(prefix.length),
			);
		const target = m?.[1] ?? m?.[2];
		if (target) found.add(target);
	}
	return PLATFORM_WORD_IDS.flatMap(([token, id]) => {
		const arches = [];
		if (found.has(`${token}-x86_64`)) arches.push("x64");
		if (found.has(`${token}-aarch64`) || found.has(`${token}-arm64`))
			arches.push("ARM64");
		return arches.length ? [`${t(id)} (${arches.join(" / ")})`] : [];
	});
}

/**
 * Coverage beside the per-OS app entries: which platforms the journal's
 * newest valid record names files for. Empty when there is no such record
 * or it names no platform, so the line is never asserted without evidence.
 */
function journalPlatformsLine(v2: V2Model): string {
	const latest = latestV2(v2, "journal");
	if (latest === undefined) return "";
	const platforms = recordPlatforms(latest);
	if (platforms.length === 0) return "";
	const text = substituteCopy(JOURNAL_PLATFORMS_LINE, {
		version: latest.version,
		platforms: andList(platforms),
	});
	return `<p>${kindTag("signed")} ${text}</p>`;
}

/** The platforms line and the apps-are-separate line, for the home register and the software index. */
function appRowsCoverage(v2: V2Model): string {
	const platforms = journalPlatformsLine(v2);
	if (platforms === "") return "";
	return `${platforms}\n<p>${trustedText(appsSeparateLine())}</p>`;
}

/** The same coverage at the top of an app's own page, with the way to the journal. */
function appPageCoverage(
	v2: V2Model,
	product: Exclude<ProductSlug, "journal">,
	linkPrefix: string,
): string {
	const platforms = journalPlatformsLine(v2);
	if (platforms === "") return "";
	return `<p>${substituteCopy(APP_PAGE_SCOPE_LINE, { product: productDisplay(product) })}</p>\n${platforms}\n<p><a href="${escapeHtml(portalHref("/software/journal/", linkPrefix))}">${trustedText(t("trust.page.thejournalsrecords"))}</a></p>`;
}

function legacyBindingLine(v2: V2VerifiedModel): string {
	if (v2.legacy.state === "bound") {
		const count = String(v2.legacy.objectCount);
		const text =
			v2.legacy.coverage === "complete"
				? substituteCopy(LEGACY_BINDING_BOUND, { count })
				: substituteCopy(LEGACY_BINDING_PARTIAL, {
						count,
						products: boundProducts(v2),
					});
		return `<p>${kindTag("verifier")} ${text}</p>`;
	}
	if (v2.legacy.state === "not-verified") {
		return `<p>${kindTag("verifier")} ${substituteCopy(LEGACY_BINDING_NOT_VERIFIED, { reason: readerReason(v2.legacy.reasonCode) })}</p>`;
	}
	return "";
}

function rawLinkCell(link: EvidenceLinkStatus): string {
	if (link.status === "linked")
		return `<a class="raw-link" href="${escapeHtml(link.link.url)}">${untrustedText(link.link.url)}</a>`;
	if (link.status === "rejected")
		return htmlCatalog(
			"trust.page.unavailablereason",
			{ reason: link.rejected.reason },
			["reason"],
		);
	return trustedText(t("trust.page.notarawlink"));
}

function linkFromUrl(url: string): EvidenceLinkStatus {
	const checked = validateRawLink(url);
	return checked.status === "linked"
		? { status: "linked", link: { url: checked.url } }
		: { status: "rejected", rejected: { reason: checked.reason } };
}

// ---- v1 model helpers ------------------------------------------------------

type ProductHistory = Extract<SubjectModel, { timeline: TimelineEntry[] }>;

function historySubject(
	model: PortalModel,
	product: "journal" | "linux",
): ProductHistory {
	const s = model.subjects.find((x) => x.product === product);
	if (!s || !("timeline" in s)) {
		throw new Error(`portal model missing ${product} subject`);
	}
	return s;
}

function tipEntry(timeline: TimelineEntry[]): EntryRecord | undefined {
	return timeline.find((t): t is EntryRecord => t.kind === "entry" && t.isTip);
}

function entryCount(timeline: TimelineEntry[]): number {
	return timeline.filter(
		(t) => t.kind === "entry" && t.axes.verification.state === "valid",
	).length;
}

function failureReason(f: ModelConstructionFailure): string {
	if (f.kind === "missing-subject") return t("trust.page.missingsubject");
	if (f.kind === "missing-object")
		return t("trust.page.noevidenceobjectatname", { name: f.declaredName });
	return f.reason;
}

function axesForProduct(
	model: PortalModel,
	subject: ProductHistory,
): AxisBlock {
	const tip = tipEntry(subject.timeline);
	if (tip) return tip.axes;
	const failure = [...subject.timeline]
		.reverse()
		.find(
			(t): t is ModelConstructionFailure =>
				t.kind === "missing-subject" ||
				t.kind === "missing-object" ||
				t.kind === "malformed",
		);
	const checkedAt = failure?.checkedAt ?? model.generatedAt;
	return {
		publication: {
			state: "paused",
			basis: model.registerDeclaration.basis,
			provenance: model.registerDeclaration.provenance,
		},
		freshness: {
			state: "unavailable",
			reason: t("trust.page.notcheckedbecausethetipentryitselfcouldnotb"),
			checkedAt,
			provenance: { kind: "verifier", checkedAt },
		},
		verification: {
			state: "unavailable",
			reason: failure
				? failureReason(failure)
				: t("trust.page.norecordwasconstructedforthisproduct"),
			checkedAt,
			provenance: { kind: "verifier", checkedAt },
		},
		rebuild: { state: "not-attempted", provenance: { kind: "register" } },
	};
}

function proveColumns(
	does: string,
	doesNot: string,
	headings: { does: string; doesNot: string } = {
		does: t("trust.page.whatthisproves"),
		doesNot: t("trust.page.whatthisdoesnotprove"),
	},
): string {
	return `<div class="prove-columns"><div class="does"><h3>${trustedText(headings.does)}</h3><p>${does}</p></div><div class="does-not"><h3>${trustedText(headings.doesNot)}</h3><p>${doesNot}</p></div></div>`;
}

function pushLink(
	rows: EvidenceRow[],
	item: string,
	detail: string,
	link: EvidenceLinkStatus,
): void {
	if (link.status === "linked") {
		rows.push({ type: "linked", item, detail, url: link.link.url });
		return;
	}
	if (link.status === "rejected") {
		rows.push({ type: "rejected", item, reason: link.rejected.reason });
		return;
	}
	rows.push({ type: "unhosted", artifact: link.artifact });
}

function groupedMembers(
	label: string,
	members: { ref: ArtifactRef; link: EvidenceLinkStatus }[],
): EvidenceRow[] {
	const linked: { name: string; url: string }[] = [];
	const rest: EvidenceRow[] = [];
	for (const m of members) {
		if (m.link.status === "linked") {
			linked.push({ name: m.ref.name, url: m.link.link.url });
		} else if (m.link.status === "rejected") {
			rest.push({
				type: "rejected",
				item: m.ref.name,
				reason: m.link.rejected.reason,
			});
		} else {
			rest.push({ type: "unhosted", artifact: m.link.artifact });
		}
	}
	const rows: EvidenceRow[] = [];
	if (linked.length > 1) {
		rows.push({
			type: "group",
			item: t("trust.page.labelcount", { label: label, count: linked.length }),
			detail: t("trust.evidence.linkcount", { count: linked.length }),
			members: linked,
		});
	} else if (linked.length === 1 && linked[0] !== undefined) {
		rows.push({
			type: "linked",
			item: label,
			detail: linked[0].name,
			url: linked[0].url,
		});
	}
	rows.push(...rest);
	return rows;
}

function evidenceRows(model: PortalModel, entry: EntryRecord): EvidenceRow[] {
	const rows: EvidenceRow[] = [];
	pushLink(
		rows,
		t("trust.page.immutableentry"),
		t("trust.page.signedledgerentry"),
		entry.entryLink,
	);
	pushLink(
		rows,
		t("trust.page.entrysignature"),
		t("trust.page.minisignsignatureovertheentry"),
		entry.entrySigLink,
	);
	if (entry.isTip) {
		if (entry.latestLink)
			pushLink(
				rows,
				t("trust.page.signedpointer"),
				t("trust.page.mutablelatestpointer"),
				entry.latestLink,
			);
		if (entry.latestSigLink)
			pushLink(
				rows,
				t("trust.page.pointersignature"),
				t("trust.page.minisignsignatureoverthepointer"),
				entry.latestSigLink,
			);
	}
	rows.push(
		...groupedMembers(t("trust.page.releasemanifests"), entry.manifests),
	);
	rows.push(
		...groupedMembers(t("trust.page.nativeproofreceipts"), entry.proofs),
	);
	// Distributed artifacts are never independently hosted on the evidence
	// surface, by architectural invariant — they are always declared by
	// name/digest, never raw-linked (transition plan § 5, IA § 2 item 4).
	// This renders every artifact as "unhosted" from its own ref data
	// unconditionally, rather than branching on `a.link.status`: `pushLink`'s
	// "linked" row type treats `item` as a fixed, trusted label everywhere
	// else it's used (it always is one, e.g. "immutable entry", "signing
	// key"), but an artifact's own name is model-derived and must go through
	// the same untrusted-string path every other model-derived string does.
	// Branching on `a.link.status` here would make that safety property hold
	// only because today's adapter happens to always set it to "unhosted",
	// not by construction.
	for (const a of entry.artifacts) {
		rows.push({
			type: "unhosted",
			artifact: {
				name: a.ref.name,
				sha256: a.ref.sha256,
				bytes: a.ref.bytes,
				note: "not independently hosted; verify by hash comparison",
			},
		});
	}
	const key = model.keys[0];
	if (key) pushLink(rows, t("trust.page.signingkey"), key.filename, key.link);
	return rows;
}

function summaryForProduct(
	product: "journal" | "linux",
	timeline: TimelineEntry[],
	v2: V2Model,
): string {
	const tip = tipEntry(timeline);
	const count = String(entryCount(timeline));
	const latest = latestV2(v2, product);
	if (latest !== undefined) {
		return substituteCopy(PRODUCT_PLAIN_SUMMARY_B, {
			product: productDisplay(product),
			version: latest.version,
			issued_at: latest.issuedAt,
		});
	}
	if (tip && tip.axes.verification.state === "invalid") {
		return htmlCatalog(
			"trust.product.summarytipinvalid",
			{ product: productDisplay(product), version: tip.version },
			["product", "version"],
		);
	}
	if (tip && tip.axes.verification.state === "unavailable") {
		return htmlCatalog(
			"trust.product.summarytipunavailable",
			{ product: productDisplay(product), version: tip.version },
			["product", "version"],
		);
	}
	if (v2Known(v2) && tip) {
		return substituteCopy(PRODUCT_PLAIN_SUMMARY_A, {
			product: productDisplay(product),
			version: tip.version,
		});
	}
	if (!tip) {
		const productName = productDisplay(product);
		const hasFailure = timeline.some(
			(item) => item.kind !== "gap" && item.kind !== "entry",
		);
		const hasEntry = timeline.some((item) => item.kind === "entry");
		if (hasFailure) {
			if (v2.state !== "absent") {
				return trustedText(
					t("trust.product.summaryv1failed", { product: productName }),
				);
			}
			return trustedText(
				t(
					hasEntry
						? "trust.product.summarytipfailed"
						: "trust.product.summaryfailed",
					{ product: productName },
				),
			);
		}
		if (v2.state === "unverified") {
			return trustedText(
				t("trust.product.summarynov1v2unchecked", { product: productName }),
			);
		}
		if (v2.state === "verified" && v2EntriesFor(v2, product).length > 0) {
			return trustedText(
				t("trust.product.summarynovalidv2", { product: productName }),
			);
		}
		return trustedText(
			t("trust.product.summaryempty", { product: productName }),
		);
	}
	return substituteCopy(productPlainSummary(product), {
		count,
		version: tip.version,
		date: tip.publishedUtc,
	});
}

function timelineHtml(
	product: "journal" | "linux",
	timeline: TimelineEntry[],
	linkPrefix: string,
): string {
	const items = timeline
		.map((item) => {
			if (item.kind === "gap") {
				return gapRow(item, linkPrefix);
			}
			if (item.kind === "entry") {
				const href = portalHref(versionPath(product, item.version), linkPrefix);
				const fresh =
					item.axes.freshness.state === "expired"
						? ` ${stateSpan("neutral", trustedText(t("trust.vocab.expired")))}`
						: "";
				return `<li><span class="v">${untrustedText(item.version)}</span> · ${untrustedText(item.publishedUtc)} · ${kindTag(item.axes.verification.provenance.kind)} ${stateSpan(verificationTone(item.axes.verification.state), trustedText(verificationStateLabel(item.axes.verification.state)))}${fresh} · <a href="${escapeHtml(href)}">${trustedText(t("trust.page.record"))}</a></li>`;
			}
			const href = portalHref(versionPath(product, item.version), linkPrefix);
			return `<li><span class="v">${untrustedText(item.version)}</span> · ${trustedText(t("trust.page.nopublishdate"))} · ${kindTag("verifier")} ${stateSpan("danger", untrustedText(failureReason(item)))} · <a href="${escapeHtml(href)}">${trustedText(t("trust.page.record"))}</a></li>`;
		})
		.join("");
	return `<ol class="timeline">${items}</ol>`;
}

function gapRow(gap: GapRecord, linkPrefix: string): string {
	const note = substituteCopy(PRODUCT_GAP_NOTE, {
		version: gap.absentVersion,
		prev: gap.afterVersion,
		next: gap.beforeVersion,
	});
	return `<li class="is-gap"><span class="v">${untrustedText(gap.absentVersion)}</span> · ${kindTag("register")} ${stateSpan("neutral", trustedText(t("trust.page.norecord")))}<div class="gap-note">${note} <a href="${escapeHtml(portalHref("/software/#coverage", linkPrefix))}">${trustedText(t("trust.page.whycoverageisstatednotimplied"))}</a></div></li>`;
}

/** The v2 records section of a product page: the v1→v2 gap note, then every record and gap the register carries for this product. */
function v2RecordsSection(
	v2: V2Model,
	slug: ProductSlug,
	v1Tip: string | undefined,
	linkPrefix: string,
): string {
	const entries = v2EntriesFor(v2, slug);
	if (v2.state !== "verified" || entries.length === 0) return "";
	const items: string[] = [];
	const firstValid = v2ValidReleases(v2, slug)[0];
	if (v1Tip !== undefined && firstValid !== undefined) {
		const note = substituteCopy(PRODUCT_GAP_NOTE_V1_TO_V2, {
			prev: v1Tip,
			next: firstValid.version,
		});
		items.push(
			`<li class="is-gap">${kindTag("register")} ${stateSpan("neutral", trustedText(t("trust.page.v1tiptofirstv2record")))}<div class="gap-note">${note} <a href="${escapeHtml(portalHref("/software/#coverage", linkPrefix))}">${trustedText(t("trust.page.whycoverageisstatednotimplied"))}</a></div></li>`,
		);
	}
	for (const entry of entries) {
		if (entry.kind === "gap") {
			const note = substituteCopy(PRODUCT_EXPECTED_GAP, {
				product: displayFor(entry),
				version: entry.version,
				basis: resolveCatalogText(entry.basis),
			});
			items.push(
				`<li class="is-gap"><span class="v">${untrustedText(entry.version)}</span> · ${kindTag("declaration")} ${stateSpan("warn", trustedText(t("trust.page.expectedrecordmissing")))}<div class="gap-note">${note}</div></li>`,
			);
			continue;
		}
		const href = portalHref(versionPath(slug, entry.version), linkPrefix);
		if (entry.verification.state === "valid") {
			items.push(
				`<li><span class="v">${untrustedText(entry.version)}</span> · ${untrustedText(entry.issuedAt)} · ${kindTag("verifier")} ${stateSpan("success", trustedText(t("trust.page.valid")))} · <a href="${escapeHtml(href)}">${trustedText(t("trust.page.record"))}</a></li>`,
			);
			continue;
		}
		const failed = substituteCopy(
			entry.verification.state === "invalid"
				? PRODUCT_RECORD_FAILED
				: PRODUCT_RECORD_UNAVAILABLE,
			{
				version: entry.version,
				reason: readerReason(entry.verification.reasonCode),
			},
		);
		items.push(
			`<li><span class="v">${untrustedText(entry.version)}</span> · ${kindTag("verifier")} ${stateSpan(verificationTone(entry.verification.state), trustedText(entry.verification.state === "invalid" ? stateDidNotVerify() : stateCouldNotBeChecked()))}<div class="gap-note">${failed} <a href="${escapeHtml(href)}">${trustedText(t("trust.page.record"))}</a></div></li>`,
		);
	}
	return `<h2>${trustedText(headingV2Records())}</h2><ol class="timeline">${items.join("")}</ol>`;
}

// ---- pages -------------------------------------------------------------------

export function renderHome(
	model: PortalModel,
	v2: V2Model,
	ctx: PageContext,
): string {
	const href = (p: string) => portalHref(p, ctx.linkPrefix);
	const journal = historySubject(model, "journal");
	const linux = historySubject(model, "linux");
	const jTip = tipEntry(journal.timeline);
	const lTip = tipEntry(linux.timeline);

	const declarationBlock = (() => {
		if (v2.state === "absent")
			return declaration({
				kind: "declaration",
				text: homePublicationDeclaration(),
			});
		if (v2.state === "unverified") {
			return `${declaration({ kind: "declaration", text: homePublicationDeclarationUnverified() })}${unverifiedCallout(v2)}`;
		}
		const first = firstValidV2(v2);
		const stateA = () => {
			if (v2.legacy.state !== "bound")
				return trustedText(homePublicationDeclarationAUnbound());
			if (v2.legacy.coverage === "complete")
				return trustedText(homePublicationDeclarationA());
			return substituteCopy(HOME_PUBLICATION_DECLARATION_A_PARTIAL, {
				products: boundProducts(v2),
			});
		};
		const text =
			first === undefined
				? stateA()
				: substituteCopy(HOME_PUBLICATION_DECLARATION_B, {
						product: displayFor(first),
						version: first.version,
					});
		return `<div class="declaration">${kindTag("declaration")}<p>${text}</p></div>${legacyBindingLine(v2)}`;
	})();

	const publicationCell = (slug: ProductSlug): string => {
		if (v2.state === "absent")
			return `${kindTag("declaration")} ${stateSpan("neutral", trustedText(t("trust.vocab.paused")))}`;
		const override = publicationOverride(v2, slug);
		if (override === undefined) return "";
		return `${kindTag(override.kind)} ${stateSpan(override.tone, trustedText(override.label))}`;
	};

	const rowFor = (
		slug: ProductSlug,
		tip: EntryRecord | undefined,
		timeline?: TimelineEntry[],
	): { publication: string; latest: string } => {
		const latest = latestV2(v2, slug);
		if (latest !== undefined) {
			return {
				publication: publicationCell(slug),
				latest: substituteCopy(HOME_REGISTER_SUMMARY_ROW_V2, {
					version: latest.version,
					date: latest.issuedAt,
				}),
			};
		}
		if (slug === "windows" || slug === "macos" || slug === "tmux") {
			if (slug === "windows" && v2.state === "absent")
				return {
					publication: `${kindTag("register")} ${stateSpan("neutral", trustedText(t("trust.page.norecordsinthisregister")))}`,
					latest: trustedText(homeRegisterSummaryRow(false)),
				};
			const status = appRecordStatus(v2, slug);
			return {
				publication: `${kindTag(status.kind)} ${stateSpan(status.tone, trustedText(status.label))}`,
				latest: trustedText(status.label),
			};
		}
		if (v2.state === "absent") {
			if (tip !== undefined) {
				return {
					publication: publicationCell(slug),
					latest:
						tip.axes.verification.state !== "valid"
							? `${kindTag("verifier")} ${stateSpan(verificationTone(tip.axes.verification.state), trustedText(verificationStateLabel(tip.axes.verification.state)))}`
							: substituteCopy(homeRegisterSummaryRow(true), {
									version: tip.version,
									date: tip.publishedUtc,
								}),
				};
			}
			const hasFailure =
				timeline?.some(
					(item) => item.kind !== "gap" && item.kind !== "entry",
				) ?? false;
			return {
				publication: publicationCell(slug),
				latest: hasFailure
					? `${kindTag("verifier")} ${stateSpan("warn", trustedText(stateCouldNotBeChecked()))}`
					: trustedText(homeRegisterSummaryRow(false)),
			};
		}
		if (v2.state === "unverified" && tip === undefined) {
			return {
				publication: publicationCell(slug),
				latest: `${kindTag("verifier")} ${stateSpan("warn", trustedText(stateCouldNotBeChecked()))}`,
			};
		}
		const v2Entries = v2EntriesFor(v2, slug);
		const v2HasFailedRelease = v2Entries.some(
			(entry) =>
				entry.kind === "release" && entry.verification.state !== "valid",
		);
		if (v2.state === "verified" && v2HasFailedRelease) {
			const status = appRecordStatus(v2, slug);
			return {
				publication: `${kindTag(status.kind)} ${stateSpan(status.tone, trustedText(status.label))}`,
				latest: trustedText(status.label),
			};
		}
		if (tip === undefined) {
			const hasFailure =
				timeline?.some(
					(item) => item.kind !== "gap" && item.kind !== "entry",
				) ?? false;
			if (hasFailure) {
				return {
					publication: `${kindTag("verifier")} ${stateSpan("warn", trustedText(stateCouldNotBeChecked()))}`,
					latest: trustedText(stateCouldNotBeChecked()),
				};
			}
			if (v2.state === "verified" && v2Entries.length > 0) {
				const status = appRecordStatus(v2, slug);
				return {
					publication: `${kindTag(status.kind)} ${stateSpan(status.tone, trustedText(status.label))}`,
					latest: trustedText(status.label),
				};
			}
			return {
				publication: `${kindTag("register")} ${stateSpan("neutral", trustedText(t("trust.page.norecordsinthisregister")))}`,
				latest: trustedText(t("trust.page.norecordsinthisregister")),
			};
		}
		if (tip.axes.verification.state !== "valid") {
			return {
				publication: publicationCell(slug),
				latest: `${kindTag("verifier")} ${stateSpan(verificationTone(tip.axes.verification.state), trustedText(verificationStateLabel(tip.axes.verification.state)))}`,
			};
		}
		if (v2.state === "verified" && v2Entries.length > 0) {
			const status = appRecordStatus(v2, slug);
			return {
				publication: publicationCell(slug),
				latest: `${kindTag(status.kind)} ${stateSpan(status.tone, trustedText(status.label))}`,
			};
		}
		return {
			publication: publicationCell(slug),
			latest: substituteCopy(
				v2.state === "unverified"
					? HOME_REGISTER_SUMMARY_ROW_V1_CLOSED_UNCHECKED
					: HOME_REGISTER_SUMMARY_ROW_V1_CLOSED,
				{ version: tip.version },
			),
		};
	};
	const j = rowFor("journal", jTip, journal.timeline);
	const l = rowFor("linux", lTip, linux.timeline);
	const w = rowFor("windows", undefined);
	const extraRows = (["macos"] as const)
		.map((slug) => {
			const row = rowFor(slug, undefined);
			return `<tr><td><a href="${escapeHtml(href(`/software/${slug}/`))}">${trustedText(productDisplay(slug))}</a></td><td>${row.publication}</td><td>${row.latest}</td></tr>`;
		})
		.join("");

	const main = `
<h1>${trustedText(t("trust.page.trustsolstoneapp"))}</h1>
<p>${trustedText(homeHeroExplainer())}</p>
${declarationBlock}
<h2>${trustedText(t("trust.page.theregisterataglance"))}</h2>
<p>${trustedText(homeRegisterSummaryLead())}</p>
${appRowsCoverage(v2)}
<div class="table-scroll"><table class="register-table">
<caption class="sr-only">${trustedText(t("trust.page.softwarepublicationregistersummary"))}</caption>
<thead><tr><th scope="col">${trustedText(t("trust.page.product"))}</th><th scope="col">${trustedText(t("trust.vocab.publication"))}</th><th scope="col">${trustedText(t("trust.page.latestrecordedrelease"))}</th></tr></thead>
<tbody>
<tr><td><a href="${escapeHtml(href("/software/journal/"))}">${trustedText(productDisplay("journal"))}</a></td><td>${j.publication}</td><td>${j.latest}</td></tr>
<tr><td><a href="${escapeHtml(href("/software/linux/"))}">${trustedText(productDisplay("linux"))}</a></td><td>${l.publication}</td><td>${l.latest}</td></tr>
<tr><td><a href="${escapeHtml(href("/software/windows/"))}">${trustedText(productDisplay("windows"))}</a></td><td>${w.publication}</td><td>${w.latest}</td></tr>
${extraRows}
</tbody>
</table></div>
<h2>${trustedText(t("trust.page.godeeper"))}</h2>
<ul>
<li><a href="${escapeHtml(href("/software/"))}">${trustedText(t("trust.page.softwareregister"))}</a></li>
<li><a href="${WHITEPAPER_PATH}">${trustedText(t("trust.page.confidentialprocessingwhitepaper"))}</a></li>
<li><a href="${escapeHtml(href("/whitepapers/"))}">${trustedText(t("trust.whitepapers.homelink"))}</a></li>
<li><a href="https://transparency.solstone.app/software/spp/8bd8173/index.html">${trustedText(t("trust.page.confidentialprocessingappliancerecord8bd8173pub"))}</a></li>
<li><a href="https://transparency.solstone.app/software/spp/1630bf4/index.html?source=1">${trustedText(t("trust.page.confidentialprocessingappliancerecord1630bf4pub"))}</a></li>
<li><a href="https://transparency.solstone.app/software/spp/9968c21/index.html?source=1">${trustedText(t("trust.page.confidentialprocessingappliancerecord9968c21pub"))}</a></li>
<li><a href="https://transparency.solstone.app/software/spp/8e4291d/index.html?source=1">${trustedText(t("trust.page.confidentialprocessingappliancerecord8e4291dpub"))}</a></li>
<li><a href="https://transparency.solstone.app/software/spp/34a6c82/index.html">${trustedText(t("trust.page.confidentialprocessingappliance"))}</a> ${trustedText(t("trust.page.buildandverificationreportid", { id: "34a6c82" }))}</li>
<li><a href="${escapeHtml(href("/verify/"))}">${trustedText(v2Known(v2) ? t("trust.home.verifylead", { lead: "v2" }) : t("trust.home.verifylead", { lead: "v1" }))}</a></li>
<li><a href="${escapeHtml(href("/keys/"))}">${trustedText(v2Known(v2) ? t("trust.keys.linklabel", { label: "v2" }) : t("trust.keys.linklabel", { label: "v1" }))}</a></li>
<li><a href="${escapeHtml(href("/about/"))}">${trustedText(t("trust.page.aboutthisregister"))}</a></li>
</ul>`;
	return shell({
		title: t("trust.page.trustsolstoneapp"),
		current: "home",
		ctx,
		main,
	});
}

export function renderSoftwareIndex(
	model: PortalModel,
	v2: V2Model,
	ctx: PageContext,
): string {
	const href = (p: string) => portalHref(p, ctx.linkPrefix);
	const journal = historySubject(model, "journal");
	const linux = historySubject(model, "linux");
	const jTip = tipEntry(journal.timeline);
	const lTip = tipEntry(linux.timeline);
	const card = (
		slug: ProductSlug,
		tip: EntryRecord | undefined,
		timeline?: TimelineEntry[],
	): string => {
		const latest = latestV2(v2, slug);
		if (latest !== undefined)
			return `${kindTag("signed")} <span class="mono">${untrustedText(latest.version)}</span> ${trustedText(t("trust.page.latestrecorded"))}`;

		if (slug === "windows" || slug === "macos" || slug === "tmux") {
			const status = appRecordStatus(v2, slug);
			return `${kindTag(status.kind)} ${stateSpan(status.tone, trustedText(status.label))}`;
		}
		const v2Entries = v2EntriesFor(v2, slug);
		const v2HasFailedRelease = v2Entries.some(
			(entry) =>
				entry.kind === "release" && entry.verification.state !== "valid",
		);
		if (v2.state === "verified" && v2HasFailedRelease) {
			const status = appRecordStatus(v2, slug);
			return `${kindTag(status.kind)} ${stateSpan(status.tone, trustedText(status.label))}`;
		}
		if (tip !== undefined) {
			if (tip.axes.verification.state !== "valid") {
				return `${kindTag("verifier")} ${stateSpan(verificationTone(tip.axes.verification.state), trustedText(verificationStateLabel(tip.axes.verification.state)))}`;
			}
			if (v2.state === "unverified") {
				return `${kindTag("verifier")} ${stateSpan("warn", substituteCopy(HOME_REGISTER_SUMMARY_ROW_V1_CLOSED_UNCHECKED, { version: tip.version }))}`;
			}
			return `${kindTag("signed")} <span class="mono">${untrustedText(tip.version)}</span> ${trustedText(t("trust.page.latestrecorded"))}`;
		}
		const hasFailure =
			timeline?.some((item) => item.kind !== "gap" && item.kind !== "entry") ??
			false;
		if (v2.state === "unverified" || hasFailure) {
			return `${kindTag("verifier")} ${stateSpan("warn", trustedText(stateCouldNotBeChecked()))}`;
		}
		if (v2.state === "verified" && v2Entries.length > 0) {
			const status = appRecordStatus(v2, slug);
			return `${kindTag(status.kind)} ${stateSpan(status.tone, trustedText(status.label))}`;
		}
		return `${kindTag("register")} ${stateSpan("neutral", trustedText(t("trust.page.norecordsinthisregister")))}`;
	};
	const coverage = declaration({
		kind: "declaration",
		text:
			anyValidV2(v2) && v2.state === "verified"
				? softwareCoverageCaveatB()
				: softwareCoverageCaveat(),
	}).replace(
		'<div class="declaration">',
		'<div class="declaration" id="coverage">',
	);
	const unmapped = (() => {
		if (v2.state !== "verified" || v2.unmappedProducts.length === 0) return "";
		const note = substituteCopy(SOFTWARE_UNMAPPED_PRODUCTS, {
			products: andList(v2.unmappedProducts),
		});
		const links = v2.software
			.filter((s) => s.slug === undefined && s.kind === "release")
			.map(
				(s) =>
					`<li>${untrustedText(`${s.product} ${s.version}`)} ${s.kind === "release" ? rawLinkCell(s.recordLink) : ""}</li>`,
			)
			.join("");
		return `<div class="declaration">${kindTag("register")}<p>${note}</p>${links === "" ? "" : `<ul>${links}</ul>`}</div>`;
	})();
	const main = `
<h1>${trustedText(t("trust.page.thesoftwareregister"))}</h1>
<p>${trustedText(softwareIndexLead())}</p>
<p>${trustedText(softwareScopeLine())}</p>
${coverage}${unmapped}
<h2>${trustedText(t("trust.page.products"))}</h2>
${appRowsCoverage(v2)}
<div class="card-grid">
<div class="card"><a class="card-link" href="${escapeHtml(href("/software/journal/"))}"><h3>${trustedText(productDisplay("journal"))}</h3><p>${card("journal", jTip, journal.timeline)}</p></a></div>
<div class="card"><a class="card-link" href="${escapeHtml(href("/software/linux/"))}"><h3>${trustedText(productDisplay("linux"))}</h3><p>${card("linux", lTip, linux.timeline)}</p></a></div>
<div class="card"><a class="card-link" href="${escapeHtml(href("/software/windows/"))}"><h3>${trustedText(productDisplay("windows"))}</h3><p>${card("windows", undefined)}</p></a></div>
${(["macos"] as const).map((slug) => `<div class="card"><a class="card-link" href="${escapeHtml(href(`/software/${slug}/`))}"><h3>${trustedText(productDisplay(slug))}</h3><p>${card(slug, undefined)}</p></a></div>`).join("")}
</div>`;
	return shell({
		title: t("trust.page.softwaretrustsolstoneapp"),
		current: "software",
		ctx,
		breadcrumbs: [
			{ href: "/", label: t("trust.page.home") },
			{ label: t("trust.page.software") },
		],
		main,
	});
}

/** The axis block a product page shows: the latest valid v2 record's axes when one exists, else the v1 tip's with the publication row re-read against the v2 model. */
function productAxes(
	model: PortalModel,
	v2: V2Model,
	slug: "journal" | "linux",
	subject: ProductHistory,
	linkPrefix: string,
): string {
	const latest = latestV2(v2, slug);
	if (latest !== undefined && v2.state === "verified") {
		return v2AxisBlock({
			publication: {
				kind: "declaration",
				label: axisPublicationB(),
				tone: "neutral",
			},
			freshness: {
				state: "asserted",
				assertedUntil: v2.freshness.assertedUntil,
				sourceUrl: v2.freshness.provenance.sourceUrl,
			},
			verification: latest.verification,
			links: { verifyHref: portalHref("/verify/#v2", linkPrefix) },
		});
	}
	return axisBlock(
		axesForProduct(model, subject),
		{ verifyHref: portalHref("/verify/", linkPrefix) },
		publicationOverride(v2, slug),
	);
}

export function renderProduct(
	model: PortalModel,
	v2: V2Model,
	product: ProductSlug,
	ctx: PageContext,
): string {
	const href = (p: string) => portalHref(p, ctx.linkPrefix);
	const display = productDisplay(product);
	const title = t("trust.page.producttrustsolstoneapp", { product: display });
	const crumbs = [
		{ href: "/", label: t("trust.page.home") },
		{ href: "/software/", label: t("trust.page.software") },
		{ label: display },
	];
	if (product === "windows" || product === "macos" || product === "tmux") {
		const latest = latestV2(v2, product);
		if (latest !== undefined && v2.state === "verified") {
			const main = `
<h1>${trustedText(display)}</h1>
${appPageCoverage(v2, product, ctx.linkPrefix)}
<p>${substituteCopy(PRODUCT_NO_V1_SUMMARY_B, { product: display, version: latest.version, issued_at: latest.issuedAt })}</p>
${v2AxisBlock({
	publication: {
		kind: "declaration",
		label: axisPublicationB(),
		tone: "neutral",
	},
	freshness: {
		state: "asserted",
		assertedUntil: v2.freshness.assertedUntil,
		sourceUrl: v2.freshness.provenance.sourceUrl,
	},
	verification: latest.verification,
	links: { verifyHref: href("/verify/#v2") },
})}
${v2RecordsSection(v2, product, undefined, ctx.linkPrefix)}
<p><a href="${escapeHtml(href("/software/"))}">${trustedText(t("trust.page.backtothesoftwareregister"))}</a></p>`;
			return shell({
				title,
				current: "software",
				ctx,
				breadcrumbs: crumbs,
				main,
			});
		}
		if (v2.state === "unverified") {
			return shell({
				title,
				current: "software",
				ctx,
				breadcrumbs: crumbs,
				main: `<h1>${trustedText(display)}</h1>${unverifiedCallout(v2)}`,
			});
		}
		const entries = v2EntriesFor(v2, product);
		const main = `
<h1>${trustedText(display)}</h1>
${appPageCoverage(v2, product, ctx.linkPrefix)}
${entries.length === 0 ? declaration({ kind: "register", text: product === "windows" ? (v2.state === "absent" ? windowsAbsenceExplainer() : windowsAbsenceExplainerStateA()) : appRecordStatus(v2, product).label, tone: "neutral" }) : ""}
${entries.length === 0 && (product === "windows" || v2.state === "verified") ? `<p>${trustedText(windowsOneFact())}</p>` : ""}
${v2RecordsSection(v2, product, undefined, ctx.linkPrefix)}
<p><a href="${escapeHtml(href("/software/"))}">${trustedText(t("trust.page.backtothesoftwareregister"))}</a></p>`;
		return shell({
			title,
			current: "software",
			ctx,
			breadcrumbs: crumbs,
			main,
		});
	}
	const subject = historySubject(model, product);
	const tip = tipEntry(subject.timeline);
	const ledgerCell =
		subject.ledger.link.status === "linked"
			? `<a class="raw-link" href="${escapeHtml(subject.ledger.link.link.url)}">${untrustedText(subject.ledger.link.link.url)}</a>`
			: trustedText(t("trust.page.unavailable"));
	const timelineHeading = v2Known(v2)
		? headingV1TimelineClosed()
		: t("trust.vocab.releasetimeline");
	const main = `
<h1>${trustedText(display)}</h1>
${product === "linux" ? appPageCoverage(v2, "linux", ctx.linkPrefix) : ""}
<p>${summaryForProduct(product, subject.timeline, v2)}</p>
${productAxes(model, v2, product, subject, ctx.linkPrefix)}
${
	entryCount(subject.timeline) > 0
		? proveColumns(
				trustedText(productDoesProve(product)),
				trustedText(productDoesNotProve(product)),
				latestV2(v2, product) === undefined
					? undefined
					: { does: headingV1Proves(), doesNot: headingV1DoesNotProve() },
			)
		: ""
}${v2RecordsSection(v2, product, tip?.version, ctx.linkPrefix)}
<h2>${trustedText(timelineHeading)}</h2>
${timelineHtml(product, subject.timeline, ctx.linkPrefix)}
<h2>${trustedText(t("trust.page.thederivedchainledger"))}</h2>
${kindTag("signed")}
<div class="table-scroll"><table class="evidence-table"><tbody><tr><td>${trustedText(t("trust.page.chainledgerderived"))}</td><td>${ledgerCell}</td></tr></tbody></table></div>`;
	return shell({
		title,
		current: "software",
		ctx,
		breadcrumbs: crumbs,
		main,
	});
}

function versionSummary(
	entry: EntryRecord,
	display: string,
	v2: V2Model,
): string {
	if (entry.axes.verification.state === "invalid") {
		return htmlCatalog(
			"trust.product.versionsummaryinvalid",
			{ product: display, version: entry.version },
			["product", "version"],
		);
	}
	if (entry.axes.verification.state === "unavailable") {
		return htmlCatalog(
			"trust.product.versionsummaryunavailable",
			{ product: display, version: entry.version },
			["product", "version"],
		);
	}
	if (entry.axes.freshness.state === "fresh") {
		return htmlCatalog(
			"trust.product.versionsummaryfresh",
			{
				product: display,
				version: entry.version,
				published_utc: entry.publishedUtc,
				valid_until: entry.axes.freshness.validUntil,
			},
			["product", "version", "published_utc", "valid_until"],
		);
	}
	if (entry.axes.freshness.state === "expired") {
		return substituteCopy(
			v2Known(v2) ? VERSION_PLAIN_SUMMARY_V1_CLOSED : VERSION_PLAIN_SUMMARY,
			{
				product: display,
				version: entry.version,
				published_utc: entry.publishedUtc,
				valid_until: entry.axes.freshness.validUntil,
			},
		);
	}
	if (entry.axes.freshness.state === "not-time-bound") {
		return htmlCatalog(
			v2Known(v2)
				? VERSION_SUMMARY_NOT_TIME_BOUND_V2.id
				: VERSION_SUMMARY_NOT_TIME_BOUND.id,
			{
				product: display,
				version: entry.version,
				published_utc: entry.publishedUtc,
			},
			["product", "version", "published_utc"],
		);
	}
	return htmlCatalog(
		VERSION_SUMMARY_UNAVAILABLE.id,
		{
			product: display,
			version: entry.version,
			published_utc: entry.publishedUtc,
			reason: entry.axes.freshness.reason,
		},
		["product", "version", "published_utc", "reason"],
	);
}

export function renderVersion(
	model: PortalModel,
	v2: V2Model,
	entry: EntryRecord,
	ctx: PageContext,
): string {
	const href = (p: string) => portalHref(p, ctx.linkPrefix);
	const display = productDisplay(entry.product);
	const summary = versionSummary(entry, display, v2);
	const tag = v2Known(v2)
		? ` <span class="chain-tag">${trustedText(v1RecordTag())}</span>`
		: "";
	const tech = `<details class="tech" open><summary>${trustedText(t("trust.page.technicalfields"))}</summary><div class="body"><div class="table-scroll"><table class="evidence-table"><tbody>
<tr><td>${trustedText(t("trust.page.subject"))}</td><td>${untrustedText(display)} ${untrustedText(entry.version)}</td></tr>
<tr><td>${trustedText(t("trust.page.entrysha256"))}</td><td class="mono">${untrustedText(entry.entrySha256)}</td></tr>
<tr><td>${trustedText(t("trust.page.issuetime"))}</td><td>${untrustedText(entry.publishedUtc)}</td></tr>
<tr><td>${trustedText(t("trust.page.chainposition"))}</td><td>${entry.prevVersion ? htmlCatalog("trust.page.seqseqpreviousversion", { seq: entry.seq, version: entry.prevVersion }, ["version"]) : trustedText(t("trust.page.seqseqgenesis", { seq: entry.seq }))}</td></tr>
</tbody></table></div></div></details>`;
	const main = `
<h1>${trustedText(display)} <span class="mono">${untrustedText(entry.version)}</span>${tag}</h1>
<p>${summary}</p>
${axisBlock(entry.axes, { keysHref: href("/keys/") }, publicationOverride(v2, entry.product))}
${entry.axes.verification.state === "valid" ? proveColumns(trustedText(versionDoesProve()), trustedText(versionDoesNotProve())) : ""}
<h2>${trustedText(t("trust.page.rawevidence"))}</h2>
${evidenceTable(evidenceRows(model, entry))}
${tech}
<p><a href="${escapeHtml(href("/verify/"))}">${trustedText(t("trust.page.verifythisrecordyourself"))}</a></p>`;
	return shell({
		title: t("trust.page.productversiontrustsolstoneapp", {
			product: display,
			version: entry.version,
		}),
		current: "software",
		ctx,
		breadcrumbs: [
			{ href: "/", label: t("trust.page.home") },
			{ href: "/software/", label: t("trust.page.software") },
			{ href: `/software/${entry.product}/`, label: display },
			{ label: entry.version },
		],
		main,
	});
}

/** A v2 release record's page. A record that did not verify shows its identity, the verifier's reason, and its raw link — none of its claims. */
export function renderV2Version(
	_model: PortalModel,
	v2: V2Model,
	record: V2ReleaseRecord,
	ctx: PageContext,
): string {
	const href = (p: string) => portalHref(p, ctx.linkPrefix);
	const display = displayFor(record);
	const hasProductPage = record.slug !== undefined;
	const crumbs = [
		{ href: "/", label: t("trust.page.home") },
		{ href: "/software/", label: t("trust.page.software") },
		...(hasProductPage
			? [{ href: `/software/${record.slug}/`, label: display }]
			: [{ label: display }]),
		{ label: record.version },
	];
	const title = t("trust.page.productversiontrustsolstoneapp", {
		product: display,
		version: record.version,
	});
	const heading = `<h1>${trustedText(display)} <span class="mono">${untrustedText(record.version)}</span> <span class="chain-tag">${trustedText(v2RecordTag())}</span></h1>`;
	if (record.verification.state !== "valid" || v2.state !== "verified") {
		const bodyHtml =
			record.verification.state !== "valid"
				? `<p>${kindTag("verifier")} ${stateSpan(record.verification.state === "invalid" ? "danger" : "warn", trustedText(record.verification.state === "invalid" ? stateDidNotVerify() : stateCouldNotBeChecked()))}</p>
<p>${substituteCopy(
						record.verification.state === "invalid"
							? PRODUCT_RECORD_FAILED
							: PRODUCT_RECORD_UNAVAILABLE,
						{
							version: record.version,
							reason: readerReason(record.verification.reasonCode),
						},
					)}</p>`
				: v2.state === "unverified"
					? unverifiedCallout(v2)
					: `<p>${kindTag("verifier")} ${stateSpan("warn", trustedText(stateV2NotChecked()))}</p>`;
		const backlink = hasProductPage
			? `<p><a href="${escapeHtml(href(`/software/${record.slug}/`))}">${trustedText(t("trust.chrome.backto", { product: display }))}</a></p>`
			: `<p><a href="${escapeHtml(href("/software/"))}">${trustedText(t("trust.page.backtothesoftwareregister"))}</a></p>`;
		const main = `
${heading}
${bodyHtml}
<div class="table-scroll"><table class="evidence-table"><tbody><tr><td>${trustedText(t("trust.page.releaserecord"))}</td><td>${rawLinkCell(record.recordLink)}</td></tr></tbody></table></div>
${backlink}`;
		return shell({
			title,
			current: "software",
			ctx,
			breadcrumbs: crumbs,
			main,
		});
	}
	const summary = substituteCopy(VERSION_PLAIN_SUMMARY_V2, {
		product: display,
		version: record.version,
		issued_at: record.issuedAt,
		asserted_until: v2.freshness.assertedUntil,
	});
	const axes = v2AxisBlock({
		publication: {
			kind: "declaration",
			label: axisPublicationB(),
			tone: "neutral",
		},
		freshness: {
			state: "asserted",
			assertedUntil: v2.freshness.assertedUntil,
			sourceUrl: v2.freshness.provenance.sourceUrl,
		},
		verification: record.verification,
		links: { keysHref: href("/keys/"), verifyHref: href("/verify/#v2") },
	});
	const list = (
		items: readonly string[],
		id: "trust.claims.doesprove" | "trust.claims.doesnotprove",
	) =>
		`<ul>${items.map((i) => `<li>${untrustedText(i.length === 0 ? i : t(id, { claim: i }))}</li>`).join("")}</ul>`;
	const claims = `<h2>${trustedText(headingRecordClaims())}</h2><p>${trustedText(versionRecordClaimsLead())}</p><div class="prove-columns"><div class="does"><h3>${trustedText(t("trust.page.whatthisproves"))}</h3>${list(record.doesProve, "trust.claims.doesprove")}</div><div class="does-not"><h3>${trustedText(t("trust.page.whatthisdoesnotprove"))}</h3>${list(record.doesNotProve, "trust.claims.doesnotprove")}</div></div>`;
	const rows: EvidenceRow[] = [];
	pushLink(
		rows,
		t("trust.page.releaserecord"),
		t("trust.page.signedrecorddsseenvelopeinside"),
		record.recordLink,
	);
	if (v2.policy.state === "loaded")
		pushLink(
			rows,
			t("trust.page.authorizationpolicy"),
			t("trust.page.versionversion", {
				version: String(v2.policy.version),
			}),
			v2.policy.link,
		);
	if (v2.dsseKeys !== undefined)
		pushLink(
			rows,
			t("trust.page.signingkeyset"),
			v2.dsseKeys.targetPath,
			v2.dsseKeys.link,
		);
	pushLink(
		rows,
		t("trust.page.pinnedroot"),
		t("trust.page.versionversion", { version: String(v2.root.version) }),
		v2.root.rootLink,
	);
	pushLink(
		rows,
		t("trust.page.freshnessassertion"),
		t("trust.page.timestamprole"),
		linkFromUrl(v2.freshness.provenance.sourceUrl),
	);
	for (const artifact of record.artifacts) {
		if (artifact.link.status === "linked") {
			rows.push({
				type: "linked",
				item: t("trust.page.recordedbytes"),
				detail: t("trust.page.sha256digestlengthbytes", {
					digest: artifact.sha256,
					length: artifact.length,
				}),
				url: artifact.link.link.url,
			});
		} else if (artifact.link.status === "rejected") {
			rows.push({
				type: "rejected",
				item: artifact.url,
				reason: artifact.link.rejected.reason,
			});
		}
	}
	const tech = `<details class="tech" open><summary>${trustedText(t("trust.page.technicalfields"))}</summary><div class="body"><div class="table-scroll"><table class="evidence-table"><tbody>
<tr><td>${trustedText(t("trust.page.recordproduct"))}</td><td class="mono">${untrustedText(record.product)}</td></tr>
<tr><td>${trustedText(t("trust.page.subject"))}</td><td class="mono">${untrustedText(`software/${record.product}/${record.version}`)}</td></tr>
<tr><td>${trustedText(t("trust.page.targetpath"))}</td><td class="mono">${untrustedText(record.targetPath)}</td></tr>
<tr><td>${trustedText(t("trust.page.targetsha256"))}</td><td class="mono">${untrustedText(record.targetSha256)}</td></tr>
<tr><td>${trustedText(t("trust.page.issuedat"))}</td><td class="mono">${untrustedText(record.issuedAt)}</td></tr>
<tr><td>${trustedText(t("trust.page.signerkeyids"))}</td><td class="mono">${record.signerKeyids.map((k) => untrustedText(k)).join("<br>")}</td></tr>
${v2.policy.state === "loaded" ? `<tr><td>${trustedText(t("trust.page.policysha256"))}</td><td class="mono">${untrustedText(v2.policy.sha256)}</td></tr>` : ""}
</tbody></table></div></div></details>`;
	const verifyRecord = verifyReleaseRecordCommand(
		v2.metadataBase,
		v2.targetsBase,
		record.product,
		record.version,
	);
	const main = `
${heading}
<p>${summary}</p>
${axes}
${claims}
<h2>${trustedText(t("trust.page.rawevidence"))}</h2>
${evidenceTable(rows)}
${tech}
<h2>${trustedText(t("trust.page.verifythisrecordyourself"))}</h2>
<pre class="mono">${untrustedText(verifyRecord)}</pre>
<p><a href="${escapeHtml(href("/verify/#v3"))}">${trustedText(t("trust.page.readingtheresult"))}</a></p>`;
	return shell({ title, current: "software", ctx, breadcrumbs: crumbs, main });
}

export function renderVersionFailure(
	_model: PortalModel,
	failure: ModelConstructionFailure,
	ctx: PageContext,
): string {
	const href = (p: string) => portalHref(p, ctx.linkPrefix);
	const display = productDisplay(failure.product);
	const main = `
<h1>${trustedText(display)} <span class="mono">${untrustedText(failure.version)}</span></h1>
<p>${kindTag("verifier")} ${untrustedText(failureReason(failure))}</p>
<p>${trustedText(t("trust.page.thisrecordcouldnotbeconstructednofieldsfrom"))}</p>
<p><a href="${escapeHtml(href(`/software/${failure.product}/`))}">${trustedText(t("trust.chrome.backto", { product: display }))}</a></p>`;
	return shell({
		title: t("trust.page.productversiontrustsolstoneapp", {
			product: display,
			version: failure.version,
		}),
		current: "software",
		ctx,
		breadcrumbs: [
			{ href: "/", label: t("trust.page.home") },
			{ href: "/software/", label: t("trust.page.software") },
			{ href: `/software/${failure.product}/`, label: display },
			{ label: failure.version },
		],
		main,
	});
}

export function renderVerify(
	model: PortalModel,
	v2: V2Model,
	ctx: PageContext,
): string {
	const href = (p: string) => portalHref(p, ctx.linkPrefix);
	const filename = model.keys[0]?.filename ?? "solpbc-transparency-1.pub";
	const cmd = verifyCommand(filename);
	const v1Table = `<div class="table-scroll"><table class="evidence-table">
<thead><tr><th>${trustedText(t("trust.page.outcome"))}</th><th>${trustedText(t("trust.page.whatitmeans"))}</th></tr></thead>
<tbody>
<tr><td>${trustedText(t("trust.page.signatureverifies"))}</td><td>${trustedText(verifyOutcomePass())}</td></tr>
<tr><td>${trustedText(t("trust.page.signaturefailstoverify"))}</td><td>${trustedText(verifyOutcomeFail())}</td></tr>
<tr><td>${trustedText(t("trust.page.curlorfetchfails"))}</td><td>${trustedText(verifyOutcomeUnreachable())}</td></tr>
</tbody>
</table></div>`;
	if (!v2Known(v2)) {
		const main = `
<h1>${trustedText(t("trust.page.verifyarecordyourself"))}</h1>
<p>${trustedText(verifyMethodIntro())}</p>
<h2>${trustedText(t("trust.page.thecommand"))}</h2>
<p>${trustedText(verifyLeadIn())}</p>
<pre class="mono">${trustedText(cmd)}</pre>
<h2>${trustedText(t("trust.page.readingtheresult"))}</h2>
${v1Table}
<p><a href="${escapeHtml(href("/keys/"))}">${trustedText(t("trust.keys.linklabel", { label: "v1" }))}</a></p>`;
		return shell({
			title: t("trust.page.verifytrustsolstoneapp"),
			current: "verify",
			ctx,
			breadcrumbs: [
				{ href: "/", label: t("trust.page.home") },
				{ label: t("trust.page.verify") },
			],
			main,
		});
	}
	const v2cmd = verifyV2Command(v2.metadataBase, v2.targetsBase);
	const v3cmd = verifyReleaseCommand(v2.metadataBase, v2.targetsBase);
	const main = `
<h1>${trustedText(t("trust.page.verifywhatishereyourself"))}</h1>
<p>${trustedText(verifyTwoMethodsLead())}</p>
<h2 id="v1">${trustedText(headingV1Method())}</h2>
<p>${trustedText(verifyMethodIntro())}</p>
<p>${trustedText(verifyLeadIn())}</p>
<pre class="mono">${trustedText(cmd)}</pre>
<h3>${trustedText(t("trust.page.readingtheresult"))}</h3>
${v1Table}
<h2 id="v2">${trustedText(headingV2Method())}</h2>
<p>${trustedText(verifyMethodIntroV2())}</p>
<p>${trustedText(verifyV2LeadIn())}</p>
<pre class="mono">${untrustedText(v2cmd)}</pre>
<h3>${trustedText(t("trust.page.readingtheresult"))}</h3>
<div class="table-scroll"><table class="evidence-table">
<thead><tr><th>${trustedText(t("trust.page.outcome"))}</th><th>${trustedText(t("trust.page.whatitmeans"))}</th></tr></thead>
<tbody>
<tr><td>${trustedText(t("trust.page.acceptedexit0"))}</td><td>${trustedText(verifyOutcomeV2Accepted())}</td></tr>
<tr><td>${trustedText(t("trust.page.rejectedexit11"))}</td><td>${trustedText(verifyOutcomeV2Rejected())}</td></tr>
<tr><td>${trustedText(t("trust.page.couldnotrunexit2"))}</td><td>${trustedText(verifyOutcomeV2CouldNotRun())}</td></tr>
</tbody>
</table></div>
<h2 id="v3">${trustedText(headingV3Method())}</h2>
<p>${trustedText(verifyMethodIntroV3())}</p>
<p>${trustedText(verifyV3LeadIn())}</p>
<pre class="mono">${untrustedText(v3cmd)}</pre>
<h3>${trustedText(t("trust.page.readingtheresult"))}</h3>
<div class="table-scroll"><table class="evidence-table">
<thead><tr><th>${trustedText(t("trust.page.outcome"))}</th><th>${trustedText(t("trust.page.whatitmeans"))}</th></tr></thead>
<tbody>
<tr><td>${trustedText(t("trust.page.acceptedreleaserecordexit0"))}</td><td>${trustedText(verifyOutcomeV3Accepted())}</td></tr>
<tr><td>${trustedText(t("trust.page.rejectedexit12"))}</td><td>${trustedText(verifyOutcomeV3Rejected())}</td></tr>
<tr><td>${trustedText(t("trust.page.couldnotrunexit2"))}</td><td>${trustedText(verifyOutcomeV3CouldNotRun())}</td></tr>
</tbody>
</table></div>
<p><a href="${escapeHtml(href("/keys/"))}">${trustedText(t("trust.keys.linklabel", { label: "v2" }))}</a></p>`;
	return shell({
		title: t("trust.page.verifytrustsolstoneapp"),
		current: "verify",
		ctx,
		breadcrumbs: [
			{ href: "/", label: t("trust.page.home") },
			{ label: t("trust.page.verify") },
		],
		main,
	});
}

export function renderKeys(
	model: PortalModel,
	v2: V2Model,
	ctx: PageContext,
): string {
	const key = model.keys[0];
	const fingerprint =
		key === undefined
			? trustedText(t("trust.page.unavailable"))
			: key.fingerprint.status === "known"
				? untrustedText(key.fingerprint.value)
				: `${kindTag("verifier")} ${untrustedText(key.fingerprint.reason)}`;
	const raw =
		key?.link.status === "linked"
			? `<a class="raw-link" href="${escapeHtml(key.link.link.url)}">${untrustedText(key.link.link.url)}</a>`
			: trustedText(t("trust.page.unavailable"));
	const keyText = key ? untrustedText(key.publicKeyText) : trustedText("");
	const algorithm = trustedText(t("trust.page.ed25519"));
	const crumbs = [
		{ href: "/", label: t("trust.page.home") },
		{ label: t("trust.page.keys") },
	];
	if (!v2Known(v2)) {
		const status =
			key === undefined
				? trustedText(t("trust.page.unavailable"))
				: key.status === "active"
					? trustedText(t("trust.page.active"))
					: trustedText(t("trust.page.retired"));
		const main = `
<h1>${trustedText(t("trust.vocab.thev1signingkey"))}</h1>
${declaration({ kind: "declaration", text: keysRoleStatement() })}
<div class="table-scroll"><table class="evidence-table"><tbody>
<tr><td>${trustedText(t("trust.page.algorithm"))}</td><td>${algorithm}</td></tr>
<tr><td>${trustedText(t("trust.page.fingerprint"))}</td><td class="mono">${fingerprint}</td></tr>
<tr><td>${trustedText(t("trust.page.status"))}</td><td>${status}</td></tr>
<tr><td>${trustedText(t("trust.page.rawkeyfile"))}</td><td>${raw}</td></tr>
</tbody></table></div>
<details class="tech" open><summary>${trustedText(t("trust.page.fullpublickeytext"))}</summary><div class="body"><pre class="mono">${keyText}</pre></div></details>`;
		return shell({
			title: t("trust.page.keystrustsolstoneapp"),
			current: "keys",
			ctx,
			breadcrumbs: crumbs,
			main,
		});
	}
	const root = v2.root;
	const witnessItems = root.witnesses
		.map((w) => {
			// sol pbc's own host is linked; any other location is named and
			// shown as text, so this surface adds no third-party href.
			const own =
				w.url === "https://solpbc.org" ||
				w.url.startsWith("https://solpbc.org/");
			const location = own
				? `<a class="raw-link" href="${escapeHtml(w.url)}">${untrustedText(w.url)}</a>`
				: `<span class="mono">${untrustedText(w.url)}</span>`;
			return `<li>${untrustedText(resolveCatalogText(w.label))}: ${location}</li>`;
		})
		.join("");
	const main = `
<h1>${trustedText(keysPageTitleV2())}</h1>
<h2>${trustedText(headingV1Key())}</h2>
${declaration({ kind: "declaration", text: keysV1RoleStatementA() })}
<div class="table-scroll"><table class="evidence-table"><tbody>
<tr><td>${trustedText(t("trust.page.algorithm"))}</td><td>${algorithm}</td></tr>
<tr><td>${trustedText(t("trust.page.fingerprint"))}</td><td class="mono">${fingerprint}</td></tr>
<tr><td>${trustedText(t("trust.page.status"))}</td><td>${trustedText(keysV1Status())}</td></tr>
<tr><td>${trustedText(t("trust.page.rawkeyfile"))}</td><td>${raw}</td></tr>
</tbody></table></div>
<details class="tech" open><summary>${trustedText(t("trust.page.fullpublickeytext"))}</summary><div class="body"><pre class="mono">${keyText}</pre></div></details>
<h2 id="v2">${trustedText(headingV2Root())}</h2>
<div class="declaration">${kindTag("declaration")}<p>${
		root.keyids.length === 1
			? substituteCopy(KEYS_V2_ROOT_INTRO_SINGLE, {
					root_version: String(root.version),
				})
			: substituteCopy(KEYS_V2_ROOT_INTRO, {
					root_version: String(root.version),
					key_count: String(root.keyids.length),
					threshold: String(root.threshold),
				})
	}</p></div>
<div class="table-scroll"><table class="evidence-table"><tbody>
<tr><td>${trustedText(t("trust.page.rootversion"))}</td><td>${untrustedText(String(root.version))}</td></tr>
<tr><td>${trustedText(t("trust.page.signingthreshold"))}</td><td>${untrustedText(t("trust.page.thresholdofkeycount", { threshold: root.threshold, key_count: root.keyids.length }))}</td></tr>
<tr><td>${trustedText(t("trust.page.rootkeyids"))}</td><td class="mono">${root.keyids.map((k) => untrustedText(k)).join("<br>")}</td></tr>
<tr><td>${trustedText(t("trust.page.rootfilesha256"))}</td><td class="mono">${untrustedText(root.rootSha256)}</td></tr>
<tr><td>${trustedText(t("trust.page.rawrootfile"))}</td><td>${rawLinkCell(root.rootLink)}</td></tr>
</tbody></table></div>
<h3>${trustedText(headingWitnessLines())}</h3>
<pre class="mono">${untrustedText(root.keyidLine)}
${untrustedText(root.digestLine)}</pre>
<div class="declaration">${kindTag("declaration")}<p>${trustedText(keysWitnessLead())}</p><ul>${witnessItems}</ul></div>`;
	return shell({
		title: t("trust.page.keystrustsolstoneapp"),
		current: "keys",
		ctx,
		breadcrumbs: crumbs,
		main,
	});
}

export function renderAbout(v2: V2Model, ctx: PageContext): string {
	const link = aboutUrl();
	const raw =
		link.status === "linked"
			? `<a class="raw-link" href="${escapeHtml(link.url)}">${untrustedText(link.url)}</a>`
			: trustedText(t("trust.page.unavailable"));
	const lead = v2Known(v2)
		? `<p>${kindTag("declaration")} ${trustedText(aboutReadableBodyLead())}</p>`
		: "";
	const main = `
<h1>${trustedText(t("trust.page.aboutthisregister"))}</h1>
${lead}<pre class="mono" lang="en">${trustedText(aboutReadableBody())}</pre>
<p>${raw}</p>`;
	return shell({
		title: t("trust.page.aboutthisregistertrustsolstoneapp"),
		current: "about",
		ctx,
		breadcrumbs: [
			{ href: "/", label: t("trust.page.home") },
			{ label: t("trust.page.aboutthisregister") },
		],
		main,
	});
}

/** Every public version of the whitepaper, newest first. Independent of both registers. */
export function renderWhitepapers(ctx: PageContext): string {
	const [current] = WHITEPAPER_VERSIONS;
	const first = WHITEPAPER_VERSIONS[WHITEPAPER_VERSIONS.length - 1] ?? current;
	const day = (iso: string) =>
		`<time datetime="${escapeHtml(iso)}">${trustedText(localDay(iso))}</time>`;
	const rows = WHITEPAPER_VERSIONS.map((paper) => {
		const label =
			paper === current
				? t("trust.whitepapers.currentversion", { version: paper.version })
				: paper.version;
		return `<tbody>
<tr class="paper-version"><td><a href="${escapeHtml(whitepaperVersionPath(paper.version))}">${trustedText(label)}</a></td><td>${day(paper.describes)}</td><td>${day(paper.published)}</td></tr>
<tr><td colspan="3">${trustedText(t("trust.whitepapers.columnsha256"))} <span class="mono">${trustedText(paper.sha256)}</span></td></tr>
</tbody>`;
	}).join("\n");
	const main = `
<h1>${trustedText(t("trust.whitepapers.heading"))}</h1>
<h2 id="confidential-processing" lang="en">${trustedText(t("trust.whitepapers.papertitle"))}</h2>
<p>${trustedText(t("trust.whitepapers.lead"))}</p>
<p><a href="${WHITEPAPER_PATH}">${trustedText(t("trust.whitepapers.readcurrent", { version: current.version }))}</a></p>
<div class="table-scroll"><table class="register-table" aria-labelledby="confidential-processing">
<thead><tr><th scope="col">${trustedText(t("trust.whitepapers.columnversion"))}</th><th scope="col">${trustedText(t("trust.whitepapers.columndescribes"))}</th><th scope="col">${trustedText(t("trust.whitepapers.columnpublished"))}</th></tr></thead>
${rows}
</table></div>
<p>${trustedText(t("trust.whitepapers.footnote", { version: first.version }))}</p>`;
	return shell({
		title: t("trust.whitepapers.title"),
		current: "none",
		ctx,
		breadcrumbs: [
			{ href: "/", label: t("trust.page.home") },
			{ label: t("trust.whitepapers.heading") },
		],
		main,
	});
}

export function renderNotFound(
	variant: "generic" | "version-shaped",
	ctx: PageContext,
	product?: ProductSlug,
): string {
	const href = (p: string) => portalHref(p, ctx.linkPrefix);
	if (variant === "version-shaped" && product !== undefined) {
		const display = productDisplay(product);
		const main = `
<h1>${trustedText(t("trust.page.norecordatthisversion"))}</h1>
<p>${trustedText(notFoundVersionShaped())}</p>
<p><a href="${escapeHtml(href(`/software/${product}/`))}">${trustedText(t("trust.page.viewproduct", { product: display }))}</a></p>`;
		return shell({
			title: t("trust.page.norecordatthisversiontrustsolstoneapp"),
			current: "none",
			ctx,
			main,
		});
	}
	const main = `
<h1>${trustedText(t("trust.page.wedonthaveapageatthataddress"))}</h1>
<p>${trustedText(notFoundGeneric())}</p>
<p><a href="${escapeHtml(href("/"))}">${trustedText(t("trust.page.trustportalhome"))}</a> · <a href="${escapeHtml(href("/software/"))}">${trustedText(t("trust.page.softwareregister"))}</a></p>`;
	return shell({
		title: t("trust.page.notfoundtrustsolstoneapp"),
		current: "none",
		ctx,
		main,
	});
}

function degradedLine(reason: string): string {
	return `<span class="marker">${trustedText(t("trust.page.degraded"))}</span> ${untrustedText(reason)}`;
}

export function renderDegraded(
	degraded: ModelDegraded,
	ctx: PageContext,
): string {
	const main = `
<h1>${trustedText(t("trust.page.thisportalcannotpresenttheregisterrightnow"))}</h1>
<p>${degradedLine(degraded.reason)}</p>
<p>${trustedText(t("trust.page.thisisnotastatementaboutanyrecordtherawevi"))}</p>`;
	return shell({
		title: t("trust.page.unavailabletrustsolstoneapp"),
		current: "none",
		ctx,
		main,
	});
}

export function renderCollision(
	left: { product: string; version: string },
	right: { product: string; version: string },
	ctx: PageContext,
): string {
	const main = `
<h1>${trustedText(t("trust.page.thisportalcannotpresentcollidingrecords"))}</h1>
<p>${htmlCatalog("trust.page.tworecordsresolvedtothesamerouteleftleftver", { left: left.product, left_version: left.version, right: right.product, right_version: right.version }, ["left", "left_version", "right", "right_version"])}</p>`;
	return shell({
		title: t("trust.page.thisportalcannotpresentcollidingrecordstrusts"),
		current: "none",
		ctx,
		main,
	});
}
