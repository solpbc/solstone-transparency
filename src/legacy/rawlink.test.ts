// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import { describe, expect, test } from "bun:test";
import { INVALID_SCHEME_CANDIDATES } from "./fixtures";
import {
	entrySigUrl,
	entryUrl,
	keyUrl,
	latestSigUrl,
	latestUrl,
	ledgerUrl,
	validateRawLink,
	validateReleaseArtifactLink,
	versionMemberUrl,
} from "./rawlink";

describe("negative control 4 — invalid URL scheme / shape", () => {
	test("every hostile or malformed candidate is rejected, never clickable", () => {
		expect(INVALID_SCHEME_CANDIDATES.length).toBeGreaterThan(0);
		for (const candidate of INVALID_SCHEME_CANDIDATES) {
			const result = validateRawLink(candidate);
			expect(result.status).toBe("rejected");
		}
	});

	test("a plausible-looking but wrong host is rejected, not just a scheme mismatch", () => {
		expect(
			validateRawLink(
				"https://transparency.solstone.app.evil.example/releases/x",
			).status,
		).toBe("rejected");
	});
});

describe("release artifact link binding", () => {
	const canonical =
		"https://updates.solstone.app/solstone-journal/release/2.0.0/solstone-journal-2.0.0-linux-x86_64.tar.gz";

	test("the canonical Journal release directory is clickable", () => {
		expect(validateReleaseArtifactLink(canonical, "journal", "2.0.0")).toEqual({
			status: "linked",
			url: canonical,
		});
		expect(
			validateReleaseArtifactLink(canonical, "solstone-journal", "2.0.0")
				.status,
		).toBe("linked");
	});

	test("nearby hosts, versions, shapes, and products remain unlinked", () => {
		for (const candidate of [
			canonical.replace(
				"updates.solstone.app",
				"updates.solstone.app.evil.example",
			),
			canonical.replace("/2.0.0/", "/2.0.1/"),
			canonical.replace(
				"/solstone-journal-2.0.0",
				"/nested/solstone-journal-2.0.0",
			),
			`${canonical}?download=1`,
			canonical.replace("/release/2.0.0/", "/release/2.0.0/../2.0.0/"),
		]) {
			expect(
				validateReleaseArtifactLink(candidate, "journal", "2.0.0").status,
			).toBe("rejected");
		}
		expect(
			validateReleaseArtifactLink(canonical, "linux", "2.0.0").status,
		).toBe("rejected");
	});
});

describe("Windows journal artifact link binding", () => {
	const prefix =
		"https://updates.solstone.app/solstone-journal/release/windows/";
	const names = [
		"solstone-journal-2.0.0-windows-x86_64-setup.exe",
		"SolstoneJournal-2.0.0-full.nupkg",
		"solstone-journal-2.0.0-windows-x86_64.sha256",
		"solstone-journal-2.0.0-windows-x86_64.manifest.json",
		"solstone-journal-2.0.0-windows-aarch64-setup.exe",
		"SolstoneJournal-2.0.0-win-arm64-full.nupkg",
		"solstone-journal-2.0.0-windows-aarch64.sha256",
		"solstone-journal-2.0.0-windows-aarch64.manifest.json",
	];

	test("both complete version-named Windows sets are clickable", () => {
		for (const product of ["journal", "solstone-journal"]) {
			for (const name of names)
				expect(
					validateReleaseArtifactLink(`${prefix}${name}`, product, "2.0.0"),
				).toEqual({ status: "linked", url: `${prefix}${name}` });
		}
	});

	test("mutable feeds, other versions and other Windows names remain unlinked", () => {
		for (const candidate of [
			`${prefix}releases.win.json`,
			`${prefix}releases.win-arm64.json`,
			`${prefix}RELEASES`,
			`${prefix}SolstoneJournal-2.0.0-delta.nupkg`,
			`${prefix}SolstoneJournal-2.0.0-win-arm64-delta.nupkg`,
			`${prefix}solstone-journal-2.0.0-windows-arm64-setup.exe`,
			`${prefix}nested/SolstoneJournal-2.0.0-full.nupkg`,
		]) {
			expect(
				validateReleaseArtifactLink(candidate, "journal", "2.0.0").status,
			).toBe("rejected");
		}
		for (const name of names) {
			expect(
				validateReleaseArtifactLink(`${prefix}${name}`, "journal", "2.0.1")
					.status,
			).toBe("rejected");
			expect(
				validateReleaseArtifactLink(`${prefix}${name}`, "windows", "2.0.0")
					.status,
			).toBe("rejected");
		}
	});
});

describe("exact v1 layout binding", () => {
	test("entryUrl binds to the real fixed layout", () => {
		const result = entryUrl("solstone-journal", "1.0.22");
		expect(result).toEqual({
			status: "linked",
			url: "https://transparency.solstone.app/releases/solstone-journal/v/1.0.22/ledger-entry.json",
		});
	});

	test("entrySigUrl is the entry URL plus .minisig, never a separate invented path", () => {
		const result = entrySigUrl("solstone-journal", "1.0.22");
		expect(result).toEqual({
			status: "linked",
			url: "https://transparency.solstone.app/releases/solstone-journal/v/1.0.22/ledger-entry.json.minisig",
		});
	});

	test("versionMemberUrl uses the real retained filename, never a singular manifest.json/proof.json", () => {
		const result = versionMemberUrl(
			"solstone-linux",
			"1.0.2",
			"solstone-linux-1.0.2-linux-x86_64.rust-release-manifest.json",
		);
		expect(result).toEqual({
			status: "linked",
			url: "https://transparency.solstone.app/releases/solstone-linux/v/1.0.2/solstone-linux-1.0.2-linux-x86_64.rust-release-manifest.json",
		});
	});

	test("latestUrl/latestSigUrl bind at product scope, not per-version", () => {
		expect(latestUrl("solstone-journal")).toEqual({
			status: "linked",
			url: "https://transparency.solstone.app/releases/solstone-journal/latest.json",
		});
		expect(latestSigUrl("solstone-journal")).toEqual({
			status: "linked",
			url: "https://transparency.solstone.app/releases/solstone-journal/latest.json.minisig",
		});
	});

	test("ledgerUrl binds at product scope, never per-version", () => {
		expect(ledgerUrl("solstone-journal")).toEqual({
			status: "linked",
			url: "https://transparency.solstone.app/releases/solstone-journal/ledger.jsonl",
		});
	});

	test("keyUrl binds under releases/keys/", () => {
		expect(keyUrl("solpbc-transparency-1.pub")).toEqual({
			status: "linked",
			url: "https://transparency.solstone.app/releases/keys/solpbc-transparency-1.pub",
		});
	});
});

describe("origin app artifact link binding", () => {
	test("each app is confined to its immutable product/version directory", () => {
		const prefixes = [
			["solstone-linux", "/solstone-linux/release/2.0.0/"],
			["solstone-windows", "/solstone-windows/v/2.0.0/"],
			["solstone-macos", "/solstone-macos/releases/v2.0.0/"],
			["solstone-tmux", "/solstone-tmux/release/2.0.0/"],
		];
		for (const [product, prefix] of prefixes) {
			if (!product || !prefix) throw new Error("missing fixture");
			const url = `https://updates.solstone.app${prefix}app.bin`;
			expect(validateReleaseArtifactLink(url, product, "2.0.0").status).toBe(
				"linked",
			);
			for (const wrong of [
				url.replace("2.0.0", "2.0.1"),
				`${url}?x=1`,
				url.replace("app.bin", "nested/app.bin"),
				url.replace(prefix, `/${product}/`),
			]) {
				expect(
					validateReleaseArtifactLink(wrong, product, "2.0.0").status,
				).toBe("rejected");
			}
			expect(validateReleaseArtifactLink(url, "journal", "2.0.0").status).toBe(
				"rejected",
			);
		}
	});
});
