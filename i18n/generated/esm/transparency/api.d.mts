// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

/** Types for the generated catalog runtime. The generator ships JavaScript. */
export function render(
	locale: string,
	messageId: string,
	args?: ReadonlyArray<
		readonly [
			string,
			(
				| string
				| number
				| boolean
				| { readonly type: "cardinal" | "integer"; readonly value: number }
			),
		]
	>,
	options?: { readonly useIsolating?: boolean },
): string;

export function negotiateAcceptLanguage(
	header: string | null | undefined,
	packaged: Iterable<string> | undefined,
	options: { readonly fallback: null },
): string | null;
export function negotiateAcceptLanguage(
	header: string | null | undefined,
	packaged?: Iterable<string>,
	options?: { readonly fallback?: string },
): string;
export function negotiateAcceptLanguage(
	header: string | null | undefined,
	packaged: Iterable<string> | undefined,
	options: { readonly fallback?: string | null },
): string | null;
