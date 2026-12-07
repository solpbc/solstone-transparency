// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

export {
	foreignActiveResources,
	collectActiveResourceUrls,
} from "./active-resources";
export {
	collectHrefs,
	collectInternalHrefs,
	foreignHrefs,
	handle,
	headersFor,
	renderAll,
	type HandleOptions,
	type HeaderKind,
	type PortalResponse,
} from "./handle";
export {
	STYLESHEET_PATH,
	buildRouteTable,
	parseLocalePrefix,
	versionPath,
	type LocalePrefixResult,
} from "./routes";
export { PORTAL_CSS } from "./stylesheet";
export { handleWorkerRequest, type WorkerEnv } from "./worker-handler";
