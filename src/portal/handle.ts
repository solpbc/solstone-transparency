// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

/**
 * Request → HTML for the trust portal. Consumes a PortalModelResult;
 * never re-fetches or re-verifies evidence.
 */

import {
	SOURCE_LOCALE,
	activePackagedLocales,
	htmlLang,
	localeSlug,
	resolveLocale,
	withLocale,
} from "../../i18n/lookup";
import { ASSET_HEADERS, HTML_HEADERS } from "../legacy/response-policy";
import type { PortalModel, PortalModelResult } from "../legacy/types";
import { ABSENT_NO_PIN, type V2Model } from "../v2view/types";
import {
	type PageContext,
	renderAbout,
	renderCollision,
	renderDegraded,
	renderHome,
	renderKeys,
	renderNotFound,
	renderProduct,
	renderSoftwareIndex,
	renderV2Version,
	renderVerify,
	renderVersion,
	renderVersionFailure,
	renderWhitepapers,
} from "./pages";
import {
	type ParsedPath,
	STYLESHEET_PATH,
	type VersionTarget,
	buildRouteTable,
	normalizePath,
	parseLocalePrefix,
	parsePath,
	versionPath,
} from "./routes";
import { PORTAL_CSS } from "./stylesheet";

export interface PortalResponse {
	status: number;
	body: string;
	headers: Readonly<Record<string, string>>;
}

export interface HandleOptions {
	readonly acceptLanguage?: string | null;
	readonly search?: string;
}

export type HeaderKind = "html" | "html-fail-closed" | "asset-css";

export function headersFor(kind: HeaderKind): Readonly<Record<string, string>> {
	if (kind === "asset-css") return { ...ASSET_HEADERS };
	if (kind === "html-fail-closed") {
		return { ...HTML_HEADERS, "Cache-Control": "no-store" };
	}
	return { ...HTML_HEADERS };
}

function htmlHeaders(
	kind: "html" | "html-fail-closed",
	locale: string,
	explicit: boolean,
	packagedCount: number,
): Readonly<Record<string, string>> {
	const headers: Record<string, string> = {
		...headersFor(kind),
		"Content-Language": htmlLang(locale),
	};
	if (!explicit && packagedCount > 1) {
		headers.Vary = "Accept-Language";
	}
	return headers;
}

function redirectResponse(location: string): PortalResponse {
	const headers: Record<string, string> = {};
	for (const [k, v] of Object.entries(HTML_HEADERS)) {
		if (k === "Content-Type") continue;
		headers[k] = v;
	}
	headers.Location = location;
	return { status: 301, body: "", headers };
}

function httpStatusFromDegraded(status: number): number {
	return status >= 400 && status <= 599 ? status : 503;
}

function stylesheetResponse(): PortalResponse {
	return {
		status: 200,
		body: PORTAL_CSS,
		headers: headersFor("asset-css"),
	};
}

function pageContext(
	barePath: string,
	locale: string,
	explicit: boolean,
	indexable: boolean,
): PageContext {
	const slug = localeSlug(locale);
	const linkPrefix = explicit ? `/${slug}` : "";
	const canonicalPath =
		locale === SOURCE_LOCALE
			? barePath
			: indexable || explicit
				? `/${slug}${barePath}`
				: barePath;
	return {
		barePath,
		canonicalPath,
		explicit,
		indexable,
		linkPrefix,
	};
}

type HtmlParsed = Exclude<ParsedPath, { page: "stylesheet" }>;
type IndexableParsed = Exclude<HtmlParsed, { page: "not-found-generic" }>;

function canonicalBarePath(parsed: IndexableParsed): string {
	switch (parsed.page) {
		case "home":
			return "/";
		case "software":
			return "/software/";
		case "product":
			return `/software/${parsed.product}/`;
		case "version":
			return versionPath(parsed.product, parsed.version);
		case "verify":
			return "/verify/";
		case "keys":
			return "/keys/";
		case "about":
			return "/about/";
		case "whitepapers":
			return "/whitepapers/";
	}
}

export function handle(
	path: string,
	result: PortalModelResult,
	v2: V2Model = ABSENT_NO_PIN,
	options?: HandleOptions,
): PortalResponse {
	const packaged = activePackagedLocales();
	const prefix = parseLocalePrefix(path, packaged, options?.search ?? "");
	if (prefix.kind === "redirect") {
		return redirectResponse(prefix.location);
	}
	const explicit = prefix.kind === "explicit";
	const rawBarePath = explicit ? prefix.barePath : prefix.path;
	const rawParsed = parsePath(rawBarePath);
	if (!explicit && rawParsed.page === "stylesheet") {
		return stylesheetResponse();
	}
	const parsed: HtmlParsed =
		rawParsed.page === "stylesheet" ? { page: "not-found-generic" } : rawParsed;
	const barePath = normalizePath(rawBarePath);
	const locale = explicit
		? prefix.locale
		: resolveLocale(options?.acceptLanguage, packaged);

	return withLocale(locale, () => {
		const failClosed = (status: number, body: string): PortalResponse => ({
			status,
			body,
			headers: htmlHeaders(
				"html-fail-closed",
				locale,
				explicit,
				packaged.length,
			),
		});
		const ok = (body: string): PortalResponse => ({
			status: 200,
			body,
			headers: htmlHeaders("html", locale, explicit, packaged.length),
		});
		const notFound = (body: string): PortalResponse => ({
			status: 404,
			body,
			headers: htmlHeaders("html", locale, explicit, packaged.length),
		});

		if (!result.ok) {
			const ctx = pageContext(barePath, locale, explicit, false);
			return failClosed(
				httpStatusFromDegraded(result.degraded.httpStatus),
				renderDegraded(result.degraded, ctx),
			);
		}
		const table = buildRouteTable(result.model, v2);
		if (!table.ok) {
			const ctx = pageContext(barePath, locale, explicit, false);
			return failClosed(
				500,
				renderCollision(table.collision.left, table.collision.right, ctx),
			);
		}
		return dispatch(
			barePath,
			locale,
			explicit,
			parsed,
			result.model,
			v2,
			table.versions,
			ok,
			notFound,
		);
	});
}

function dispatch(
	barePath: string,
	locale: string,
	explicit: boolean,
	parsed: HtmlParsed,
	model: PortalModel,
	v2: V2Model,
	versions: Map<string, VersionTarget>,
	ok: (body: string) => PortalResponse,
	notFound: (body: string) => PortalResponse,
): PortalResponse {
	const okCtx = (p: IndexableParsed) =>
		pageContext(canonicalBarePath(p), locale, explicit, true);
	const errCtx = () => pageContext(barePath, locale, explicit, false);
	switch (parsed.page) {
		case "home":
			return ok(renderHome(model, v2, okCtx(parsed)));
		case "software":
			return ok(renderSoftwareIndex(model, v2, okCtx(parsed)));
		case "product":
			return ok(renderProduct(model, v2, parsed.product, okCtx(parsed)));
		case "verify":
			return ok(renderVerify(model, v2, okCtx(parsed)));
		case "keys":
			return ok(renderKeys(model, v2, okCtx(parsed)));
		case "about":
			return ok(renderAbout(v2, okCtx(parsed)));
		case "whitepapers":
			return ok(renderWhitepapers(okCtx(parsed)));
		case "not-found-generic":
			return notFound(renderNotFound("generic", errCtx()));
		case "version": {
			const key = versionPath(parsed.product, parsed.version);
			const target = versions.get(key);
			if (target === undefined) {
				return notFound(
					renderNotFound("version-shaped", errCtx(), parsed.product),
				);
			}
			if (target.kind === "v2-release")
				return ok(renderV2Version(model, v2, target.record, okCtx(parsed)));
			if (target.kind === "entry")
				return ok(renderVersion(model, v2, target.entry, okCtx(parsed)));
			return ok(renderVersionFailure(model, target.failure, okCtx(parsed)));
		}
	}
}

const STATIC_PATHS = [
	"/",
	"/software/",
	"/software/journal/",
	"/software/linux/",
	"/software/windows/",
	"/software/macos/",
	"/software/tmux/",
	"/verify/",
	"/keys/",
	"/about/",
	"/whitepapers/",
] as const;

export function renderAll(
	result: PortalModelResult,
	v2: V2Model = ABSENT_NO_PIN,
): Map<string, PortalResponse> {
	const out = new Map<string, PortalResponse>();
	out.set(STYLESHEET_PATH, stylesheetResponse());
	if (!result.ok) {
		for (const p of STATIC_PATHS) out.set(p, handle(p, result, v2));
		return out;
	}
	const table = buildRouteTable(result.model, v2);
	if (!table.ok) {
		for (const p of STATIC_PATHS) out.set(p, handle(p, result, v2));
		return out;
	}
	for (const p of STATIC_PATHS) out.set(p, handle(p, result, v2));
	for (const p of table.versions.keys()) out.set(p, handle(p, result, v2));
	return out;
}

export function collectHrefs(html: string): string[] {
	const hrefs: string[] = [];
	const re = /href=(["'])(.*?)\1/gi;
	let match: RegExpExecArray | null = re.exec(html);
	while (match !== null) {
		const href = match[2];
		if (href !== undefined) hrefs.push(href);
		match = re.exec(html);
	}
	return hrefs;
}

/** sol pbc's own witness page for the v2 root fingerprint lines: first-party, linked, never walked as a portal route. */
const OWN_WITNESS_HOST = "https://solpbc.org/";

function resolveHref(href: string, fromPath: string): string | null {
	if (href.startsWith("https://transparency.solstone.app")) return null;
	if (href.startsWith("https://trust.solstone.app")) return null;
	if (href.startsWith(OWN_WITNESS_HOST)) return null;
	if (/^[a-zA-Z][a-zA-Z0-9+.-]*:/.test(href)) return null;
	const hash = href.indexOf("#");
	const withoutHash = hash >= 0 ? href.slice(0, hash) : href;
	if (withoutHash === "" || withoutHash === "#") {
		return normalizePath(fromPath);
	}
	if (withoutHash.startsWith("/")) return normalizePath(withoutHash);
	const base = fromPath.endsWith("/") ? fromPath : `${fromPath}/`;
	return normalizePath(base + withoutHash);
}

export function collectInternalHrefs(html: string, fromPath: string): string[] {
	const out: string[] = [];
	for (const href of collectHrefs(html)) {
		const resolved = resolveHref(href, fromPath);
		if (resolved === null) continue;
		// The worker serves /static/ files from ASSETS, so they are not routes.
		if (resolved !== STYLESHEET_PATH && resolved.startsWith("/static/"))
			continue;
		out.push(resolved);
	}
	return out;
}

export function foreignHrefs(html: string): string[] {
	return collectHrefs(html).filter((href) => {
		if (href.startsWith("https://transparency.solstone.app")) return false;
		if (
			href === "https://trust.solstone.app" ||
			href.startsWith("https://trust.solstone.app/")
		)
			return false;
		if (href.startsWith(OWN_WITNESS_HOST)) return false;
		if (href.startsWith("/") || href.startsWith("#")) return false;
		if (!/^[a-zA-Z][a-zA-Z0-9+.-]*:/.test(href)) return false;
		return true;
	});
}
