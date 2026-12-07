// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import { type CatalogRef, msg, t } from "../../i18n/lookup";

/**
 * Approved public copy for the Wave 1 legacy trust portal. Every string here
 * is reviewed content, not a draft — the portal-presentation layer renders
 * these values (substituting `{placeholder}` tokens from the typed model)
 * without rewording the surrounding sentence. This stage's entire public
 * claim is: "These are historical records of what sol pbc published."
 * Nothing here may be read to assert more.
 *
 * All lookups happen on call so every request renders in its active locale.
 */

import type { ProductSlug } from "./types";

type LegacyProductSlug = Exclude<ProductSlug, "macos" | "tmux">;

export function homeHeroExplainer(): string {
	return t("trust.copy.trustsolstoneappiswheresolpbcexplainsinplai");
}

export function homePublicationDeclaration(): string {
	return t("trust.copy.publicationtothisregisterispausedrightnowby");
}

export function homeRegisterSummaryLead(): string {
	return t("trust.copy.solpbchaspublishedsignedrecordsforsomeofits");
}

/** One row per product on the home page's at-a-glance table. */
export function homeRegisterSummaryRow(hasRecords: true): CatalogRef;
export function homeRegisterSummaryRow(hasRecords: false): string;
export function homeRegisterSummaryRow(
	hasRecords: boolean,
): string | CatalogRef {
	if (hasRecords) return msg("trust.home.registerrow", { state: "hasrecord" });
	// The empty line does not print the date or the version. The message
	// still requires both arguments, and they stay blank.
	return t("trust.home.registerrow", {
		state: "empty",
		date: "",
		version: "",
	});
}

export function softwareCoverageCaveat(): string {
	return t("trust.copy.theproductsbelowaretheoneswevepublishedatle");
}

export function softwareIndexLead(): string {
	return t("trust.copy.solpbchaspublishedsignedrecordsforsomeofits");
}

export function productPlainSummary(
	product: LegacyProductSlug,
): string | CatalogRef {
	if (product === "journal") return msg("trust.product.summaryjournalcount");
	if (product === "linux")
		return msg("trust.copy.thisregisterholdscountsignedrecordforsolstone");
	return t("trust.copy.thisregisterholdsnosignedrecordsforsolstones");
}

/**
 * The sentence an empty journal or linux timeline used to show, with the
 * `{count}` tokens still unfilled. Filling them would change that page.
 */
export function productPlainSummaryUnfilled(
	product: Exclude<LegacyProductSlug, "windows">,
): string {
	if (product === "journal") {
		return "this register holds {count} signed records for solstone's journal release, most recently version {version}, signed {date}.";
	}
	return "this register holds {count} signed record for solstone's linux release, version {version}, signed {date}.";
}

export function productDoesProve(product: LegacyProductSlug): string {
	if (product === "journal")
		return t("trust.copy.thatsolpbcsignedarecordnamingtheseexactarti");
	if (product === "linux")
		return t("trust.copy.thatsolpbcsignedarecordnamingthisreleasesex");
	return t("trust.copy.thatourregistercurrentlyhasnosignedrecordfor");
}

export function productDoesNotProve(product: LegacyProductSlug): string {
	if (product === "journal")
		return t("trust.copy.thattheseareallthejournalversionsweverelease");
	if (product === "linux")
		return t("trust.copy.thatthisistheonlylinuxreleasewevemadeortha");
	return t("trust.copy.thatsolstonehasneverbeenreleasedforwindows");
}

export const PRODUCT_GAP_NOTE = msg(
	"trust.copy.theresnorecordhereforversionthechainrunsfro",
);

export function windowsAbsenceExplainer(): string {
	return t("trust.copy.thisregisterhasnosignedrecordsforawindowsre");
}

export const VERSION_PLAIN_SUMMARY = msg(
	"trust.copy.thisisthesignedrecordofproductversionpublish2",
);

export function versionDoesProve(): string {
	return t("trust.copy.thatsolpbcssigningkeyattestedtheseexactartif");
}

export function versionDoesNotProve(): string {
	return t("trust.copy.thatthesourcecodewepointtoproducedtheseexac");
}

export function versionArtifactNote(): string {
	return t("trust.copy.thedistributedfilesthemselvesarenthostedonthi");
}

export function verifyMethodIntro(): string {
	return t("trust.copy.everyrecordonthissiteissignedandyoucanchec");
}

export function verifyOutcomePass(): string {
	return t("trust.copy.thesignaturechecksoutthisexactrecordmatchesw");
}

export function verifyOutcomeFail(): string {
	return t("trust.copy.thesignaturedoesntcheckoutdonttrustthiscopy");
}

export function verifyOutcomeUnreachable(): string {
	return t("trust.copy.wecouldntcompletethecheckusuallyanetworkora");
}

export function keysRoleStatement(): string {
	return t("trust.copy.thiskeyverifieseverysignedrecordpublishedint");
}

/**
 * Verbatim reflow of the live `releases/ABOUT.txt` object (fetched and
 * confirmed byte-for-byte, 2026-09-01). Re-fetch and diff against this text
 * at build time — the object is outside this repository's control and could
 * change before deploy; if it has, render the live bytes, not this copy.
 */
export function aboutReadableBody(): string {
	return t("trust.about.body");
}

export function notFoundGeneric(): string {
	return t("trust.copy.theresnothingatthisaddressheadbacktothetrus");
}

export function notFoundVersionShaped(): string {
	return t("trust.copy.theresnorecordhereforthatversionthatisntevi");
}

export function footerOwnershipLine(): string {
	return t("trust.copy.solstoneisatrademarkofsolpbc");
}
