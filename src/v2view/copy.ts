// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import { msg, t } from "../../i18n/lookup";

/**
 * Approved public copy for the portal's v2 states, (a) and (b) of the v2
 * claim-ceiling specification. Same contract as `src/legacy/copy.ts`: every
 * string here is reviewed content, evaluated per request in the active locale.
 */

export function homePublicationDeclarationA(): string {
	return t("trust.copy.solpbchascreateditsv2signingrootandboundth1");
}

export const HOME_PUBLICATION_DECLARATION_B = msg(
	"trust.copy.solpbcpublishesreleaserecordsunderitsv2signi",
);

/** Home declaration when the pinned root is known but the repository did not verify at build time. Rendered beside V2_UNVERIFIED. */
export function homePublicationDeclarationUnverified(): string {
	return t("trust.copy.solpbchascreateditsv2signingrooteveryv1rec");
}

export function axisPublicationA(): string {
	return t("trust.copy.nonepublishedyet");
}

export function axisPublicationB(): string {
	return t("trust.copy.publishingrecords");
}

export const HOME_REGISTER_SUMMARY_ROW_V2 = msg(
	"trust.copy.newestrecordedreleaseversionsigneddate",
);

export const HOME_REGISTER_SUMMARY_ROW_V1_CLOSED = msg(
	"trust.copy.v1chainclosedatversionnov2recordinthisregi",
);

/** The same row when the v2 register could not be checked: the negative is not asserted. */
export const HOME_REGISTER_SUMMARY_ROW_V1_CLOSED_UNCHECKED = msg(
	"trust.copy.v1chainclosedatversionv2registernotchecked",
);

export function softwareCoverageCaveatB(): string {
	return t("trust.copy.eachproductbelowshowswhetherithasasignedrec");
}

export const PRODUCT_PLAIN_SUMMARY_A = msg(
	"trust.copy.thev1chainofproductclosedatversionitishist",
);

export const PRODUCT_PLAIN_SUMMARY_B = msg(
	"trust.copy.thisregisterholdsav2releaserecordofproductv2",
);

export const PRODUCT_NO_V1_SUMMARY_B = msg(
	"trust.copy.thisregisterholdsav2releaserecordofproductv1",
);

export const PRODUCT_GAP_NOTE_V1_TO_V2 = msg(
	"trust.copy.theregistermovesfromthev1tipprevtothefirst",
);

export const PRODUCT_EXPECTED_GAP = msg(
	"trust.copy.arecordofproductversionwasexpectedbasisandi",
);

export const PRODUCT_RECORD_FAILED = msg(
	"trust.copy.therecordforversiondidnotverifyreasonsonoth",
);

export const PRODUCT_RECORD_UNAVAILABLE = msg(
	"trust.product.recordunavailable",
);

export const VERSION_PLAIN_SUMMARY_V2 = msg(
	"trust.copy.thisisthev2releaserecordofproductversionsig",
);

/** Replaces `VERSION_PLAIN_SUMMARY` on every v1 version page once the v2 root exists: the window passed and the chain is closed, with no pause. */
export const VERSION_PLAIN_SUMMARY_V1_CLOSED = msg(
	"trust.copy.thisisthesignedrecordofproductversionpublish1",
);

export function versionRecordClaimsLead(): string {
	return t("trust.copy.therecordstateswhatitdoesanddoesnotprovebo");
}

export function verifyMethodIntroV2(): string {
	return t("trust.copy.v2recordsarecoveredbyverifyv2whichchecksthe");
}

export function verifyTwoMethodsLead(): string {
	return t("trust.copy.therearethreewaystocheckwhatisherev1record");
}

export function verifyMethodIntroV3(): string {
	return t("trust.copy.verifyreleasechecksonev2recorditwalksfromyo");
}

export function verifyOutcomeV3Accepted(): string {
	return t("trust.copy.thecommandprintedacceptedreleaserecordandexit");
}

export function verifyOutcomeV3Rejected(): string {
	return t("trust.copy.thecommandprintedrejectedwithareasonandexite2");
}

export function verifyOutcomeV3CouldNotRun(): string {
	return t("trust.copy.thecommandexited2becauseitcouldntreaditsinp");
}

export function verifyOutcomeV2Accepted(): string {
	return t("trust.copy.thecommandprintedacceptedandexited0theregist");
}

export function verifyOutcomeV2Rejected(): string {
	return t("trust.copy.thecommandprintedrejectedwithareasonandexite1");
}

export function verifyOutcomeV2CouldNotRun(): string {
	return t("trust.copy.thecommandexited2becausethepinnedrootcouldnt");
}

export function keysV1RoleStatementA(): string {
	return t("trust.copy.thiskeyverifiesthev1chainonlyitsignsnothing");
}

export function keysV1Status(): string {
	return t("trust.copy.v1onlynonewsignatures");
}

export const KEYS_V2_ROOT_INTRO = msg("trust.keys.rootintro");

/** The root intro when the root has exactly one key (the 1-of-1 design). */
export const KEYS_V2_ROOT_INTRO_SINGLE = msg("trust.keys.rootintro", {
	key_count: 1,
	threshold: 1,
});

export function keysWitnessLead(): string {
	return t("trust.copy.theselinesarepublishedatmorethanonelocation");
}

export function aboutReadableBodyLead(): string {
	return t("trust.copy.thisfiledescribesthev1chaininthev1chainsow");
}

export const LEGACY_BINDING_BOUND = msg(
	"trust.copy.thev1releaserecordscountobjectsareboundinto",
);

/** When the manifests that verified do not cover every product in the v1 register: the claim is scoped to what they cover. */
export const LEGACY_BINDING_PARTIAL = msg(
	"trust.copy.thev1releaserecordsofproductscountobjectsare",
);

/** State (a) declaration when no legacy binding verified (manifests absent or failed): the root exists, nothing is claimed about the binding. */
export function homePublicationDeclarationAUnbound(): string {
	return t("trust.copy.solpbchascreateditsv2signingrootnoreleaser");
}

/** State (a) declaration when the binding covers only part of the v1 register. */
export const HOME_PUBLICATION_DECLARATION_A_PARTIAL = msg(
	"trust.copy.solpbchascreateditsv2signingrootandboundth2",
);

export const LEGACY_BINDING_NOT_VERIFIED = msg(
	"trust.copy.amanifestbindingthev1releaserecordsintothev",
);

export const V2_UNVERIFIED = msg(
	"trust.copy.thev2registerdidnotverifywhenthispagewasbu",
);

export const V2_EXPIRED = msg(
	"trust.copy.asignedvaliditywindowonthisregisterhadpassed",
);

export const SOFTWARE_UNMAPPED_PRODUCTS = msg(
	"trust.copy.thisregisteralsoholdsrecordsforproductsthisp",
);

/**
 * Windows framing once a v2 root exists: the closed-fact form, no promise of
 * a date.
 */
export function windowsAbsenceExplainerStateA(): string {
	return t("trust.copy.thev1chainrecordednoreleaseofsolstoneforwin");
}

/**
 * Coverage beside the per-OS app rows: the journal is one product across
 * platforms, and its platforms are read from its newest record's file names.
 */
export const JOURNAL_PLATFORMS_LINE = msg("trust.software.journalplatforms");

export function appsSeparateLine(): string {
	return t("trust.copy.solstoneforlinuxandsolstoneforwindowsaresepa");
}

/** The same scope on an app's own page. */
export const APP_PAGE_SCOPE_LINE = msg(
	"trust.copy.thispageisaboutproductthesolstoneappthejour",
);
