// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

/**
 * Worker HTTP request router shared by `worker.ts` and unit tests so request
 * header and query forwarding stay tested without generated snapshot files.
 */

import { ASSET_HEADERS, HTML_HEADERS } from "../legacy/response-policy";
import type { PortalModelResult } from "../legacy/types";
import { ABSENT_NO_PIN, type V2Model } from "../v2view/types";
import { handle } from "./handle";
import { STYLESHEET_PATH } from "./routes";
import { buildSitemap } from "./sitemap";

export interface WorkerEnv {
	ASSETS: { fetch(request: Request): Promise<Response> };
}

export async function handleWorkerRequest(
	request: Request,
	env: WorkerEnv,
	result: PortalModelResult,
	v2: V2Model = ABSENT_NO_PIN,
): Promise<Response> {
	const url = new URL(request.url);
	if (url.pathname === "/sitemap.xml") {
		const headers = new Headers(HTML_HEADERS);
		headers.set("Content-Type", "application/xml; charset=utf-8");
		return new Response(buildSitemap(result, v2), {
			status: 200,
			headers,
		});
	}
	if (
		url.pathname === "/robots.txt" ||
		(url.pathname !== STYLESHEET_PATH && url.pathname.startsWith("/static/"))
	) {
		const assetRes = await env.ASSETS.fetch(request);
		// Every ASSET_HEADERS value except Content-Type: a real static file's
		// own auto-detected media type (e.g. font/woff2) is correct and must
		// not be overwritten by the CSS-specific value this policy also names.
		const headers = new Headers(assetRes.headers);
		for (const [k, v] of Object.entries(ASSET_HEADERS)) {
			if (k === "Content-Type") continue;
			headers.set(k, v);
		}
		return new Response(assetRes.body, {
			status: assetRes.status,
			headers,
		});
	}
	const res = handle(url.pathname, result, v2, {
		acceptLanguage: request.headers.get("Accept-Language"),
		search: url.search,
	});
	return new Response(res.body, {
		status: res.status,
		headers: res.headers,
	});
}
