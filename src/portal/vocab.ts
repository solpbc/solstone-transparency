// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import { msg, t } from "../../i18n/lookup";

/**
 * Closed structural vocabulary for the portal, evaluated per request in the
 * active locale. Do not rephrase.
 */

import type { ProductSlug } from "../legacy/types";

export function axisPublication(): string {
	return t("trust.vocab.publication");
}
export function axisFreshness(): string {
	return t("trust.vocab.evidencefreshness");
}
export function axisVerification(): string {
	return t("trust.vocab.verification");
}
export function axisRebuild(): string {
	return t("trust.vocab.rebuild");
}

export function kindSigned(): string {
	return t("trust.vocab.signed");
}
export function kindRegister(): string {
	return t("trust.vocab.register");
}
export function kindDeclaration(): string {
	return t("trust.vocab.solpbcsays");
}
export function kindVerifier(): string {
	return t("trust.vocab.verifier");
}

const PRODUCT_DISPLAY_IDS = {
	journal: "trust.vocab.thejournal",
	linux: "trust.vocab.solstoneforlinux",
	windows: "trust.vocab.solstoneforwindows",
	macos: "trust.vocab.solstoneformacos",
	tmux: "trust.vocab.solstonefortmux",
} as const satisfies Record<ProductSlug, Parameters<typeof t>[0]>;

/**
 * Display names: the journal is "the journal"; an app for a platform is
 * "solstone for <os>".
 */
export function productDisplay(slug: ProductSlug): string {
	return t(PRODUCT_DISPLAY_IDS[slug]);
}

/** One line above the coverage caveat on /software/: this portal is for all of solstone. */
export function softwareScopeLine(): string {
	return t("trust.vocab.thisportalisforallofsolstonenotonlythejour");
}

export function windowsOneFact(): string {
	return t("trust.vocab.thispageshowsonefactratherthanfourseparatea");
}

/** Structural summary for a superseded (non-tip) version page. Placeholders: product, version, published_utc. */
export const VERSION_SUMMARY_NOT_TIME_BOUND = msg(
	"trust.vocab.thisisthesignedrecordofproductversionpublish2",
);

/** Structural summary for a tip whose freshness pointer could not be checked. Placeholders: product, version, published_utc, reason. */
export const VERSION_SUMMARY_UNAVAILABLE = msg(
	"trust.vocab.thisisthesignedrecordofproductversionpublish3",
);

export function verifyLeadIn(): string {
	return t("trust.vocab.fromanyreleasesrawevidencetabledownloadledger");
}

export function verifyCommand(filename: string): string {
	return t(
		"trust.vocab.minisignvmledgerentryjsonpfilenamexledgeren",
		{ filename },
		{ isolating: false },
	);
}

export function statePaused(): string {
	return t("trust.vocab.paused");
}

// ---- v2 structural vocabulary (headings, labels, command shapes) ----

export function headingV2Records(): string {
	return t("trust.vocab.v2releaserecords");
}
export function headingV1TimelineClosed(): string {
	return t("trust.vocab.v1releasetimelineclosedchain");
}
export function headingV1Method(): string {
	return t("trust.vocab.method1av1recordwithminisign");
}
export function headingV2Method(): string {
	return t("trust.vocab.method2thev2registerwithverifyv2");
}
export function headingV3Method(): string {
	return t("trust.vocab.method3onev2recordwithverifyrelease");
}
export function headingV1Key(): string {
	return t("trust.vocab.thev1signingkey");
}
export function headingV2Root(): string {
	return t("trust.vocab.thev2signingroot");
}
export function headingWitnessLines(): string {
	return t("trust.vocab.thewitnessloglinesforthisroot");
}
export function headingRecordClaims(): string {
	return t("trust.vocab.whattherecordsaysitproves");
}
export function keysPageTitleV2(): string {
	return t("trust.vocab.signingkeys");
}
export function v2RecordTag(): string {
	return t("trust.vocab.v2record");
}
export function v1RecordTag(): string {
	return t("trust.vocab.v1record");
}
export function stateAssertedUntil(): string {
	return t("trust.vocab.asserteduntil");
}
export function stateExpired(): string {
	return t("trust.vocab.expired");
}
export function stateNoRecordYet(): string {
	return t("trust.vocab.norecordyet");
}
export function stateV2NotChecked(): string {
	return t("trust.vocab.v2registernotchecked");
}
/** A v2 record that failed its check for any reason; the reason phrase beside it says which. Never "signature", because some failures leave the signature valid. */
export function stateDidNotVerify(): string {
	return t("trust.vocab.didnotverify");
}
export function headingV1Proves(): string {
	return t("trust.vocab.whatthev1recordsprove");
}
export function headingV1DoesNotProve(): string {
	return t("trust.vocab.whatthev1recordsdonotprove");
}

/** Structural summary for a non-tip v1 version page once a v2 root exists: chain position without a status word on the chain. Placeholders: product, version, published_utc. */
export const VERSION_SUMMARY_NOT_TIME_BOUND_V2 = msg(
	"trust.vocab.thisisthesignedrecordofproductversionpublish1",
);

/** The verifier's rejection reason in reader words. The code itself stays in the model and the packet, never on the page. */
export function readerReason(reason: string): string {
	switch (reason) {
		case "expired":
			return t("trust.vocab.oneofitssignedvaliditywindowshadpassed");
		case "unavailable":
		case "retrieval-failed":
			return t("trust.vocab.partoftheregistercouldnotbefetchedorchecked");
		case "hash-mismatch":
		case "length-mismatch":
		case "snapshot-mismatch":
			return t("trust.vocab.afiledidnotmatchitssigneddescription");
		case "signature-invalid":
		case "threshold-unmet":
		case "key-not-in-role":
		case "unknown-key":
		case "keyid-mismatch":
			return t("trust.vocab.asignaturedidnotcheckout");
		case "version-rollback":
			return t("trust.vocab.anolderversionwasservedthanonealreadyseen");
		case "migration-target-mismatch":
			return t("trust.vocab.av1objectdidnotmatchthemanifest");
		case "trust-store-corrupt":
			return t("trust.vocab.thecheckersownsavedstatedidnotreadback");
		case "compromised":
			return t("trust.vocab.itssigningkeyismarkedcompromisedinthepolicy");
		case "subject-mismatch":
			return t("trust.vocab.therecorddoesnotnamewhatitwaspublishedas");
		case "unrecognized-predicate":
		case "predicate-malformed":
		case "malformed":
		case "oversized":
		case "too-deep":
		case "duplicate-key":
		case "invalid-encoding":
		case "byte-length-changed":
		case "unpaired-surrogate":
		case "non-finite-number":
		case "non-integer-number":
		case "undefined-value":
		case "integer-not-round-trippable":
		case "malformed-key":
		case "wrong-key-length":
		case "wrong-signature-length":
		case "unsupported-key-type":
		case "unsupported-spec-version":
			return t("trust.vocab.afiledidnotparse");
		case "metadata-type-mismatch":
		case "payload-type-mismatch":
		case "filename-version-mismatch":
		case "snapshot-role-dropped":
			return t("trust.vocab.afiledidnotmatchitssigneddescription");
		case "dangling-keyid":
		case "degenerate-role-configuration":
		case "unsafe-target-path":
		case "delegation-too-deep":
			return t("trust.vocab.therootsrolesetupdidnotcheckout");
		case "outside-issuance-window":
		case "role-not-authorized":
			return t("trust.vocab.thesigningkeywasnotauthorizedforthisrecord");
		default:
			return t("trust.vocab.thecheckreportedreason", { reason });
	}
}

export function verifyV2LeadIn(): string {
	return t("trust.vocab.savetherawrootfilelinkedonkeysastufrootjs");
}

export function verifyV3LeadIn(): string {
	return t("trust.vocab.withthesamepinnedtufrootjsonnametherecordb");
}

export function verifyV2Command(
	metadataBase: string,
	targetsBase: string,
): string {
	return t(
		"trust.vocab.solstonetransparencyverifyv2roottufrootjsonm",
		{
			metadata: metadataBase,
			targets: targetsBase,
		},
		{ isolating: false },
	);
}
/** The record-level command. PRODUCT and VERSION are the record's own values as shown on its page. */
export function verifyReleaseCommand(
	metadataBase: string,
	targetsBase: string,
): string {
	return t(
		"trust.vocab.solstonetransparencyverifyreleaseroottufrootj1",
		{
			metadata: metadataBase,
			targets: targetsBase,
		},
		{ isolating: false },
	);
}

function shellArgument(value: string): string {
	if (/^[A-Za-z0-9][A-Za-z0-9._-]*$/.test(value)) return value;
	return `'${value.replaceAll("'", `'"'"'`)}'`;
}

export function verifyReleaseRecordCommand(
	metadataBase: string,
	targetsBase: string,
	product: string,
	version: string,
): string {
	return t(
		"trust.vocab.solstonetransparencyverifyreleaseroottufrootj2",
		{
			product: shellArgument(product),
			version: shellArgument(version),
			metadata: metadataBase,
			targets: targetsBase,
		},
		{ isolating: false },
	);
}

export function stateNotTimeBound(): string {
	return t("trust.vocab.nottimebound");
}
export function stateNotAttempted(): string {
	return t("trust.vocab.notattempted");
}
export function stateCouldNotBeChecked(): string {
	return t("trust.vocab.couldnotbechecked");
}
/** Retired in favour of `stateDidNotVerify`: an invalid outcome is not always a signature failure. */
export function stateSignatureDidNotVerify(): string {
	return t("trust.vocab.signaturedidnotverify");
}
