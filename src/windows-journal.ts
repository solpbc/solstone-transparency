// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

export function windowsJournalNames(
	version: string,
	target: "windows-x86_64" | "windows-aarch64",
) {
	const base = `solstone-journal-${version}-${target}`;
	const suffix = target === "windows-aarch64" ? "-win-arm64" : "";
	return {
		setup: `${base}-setup.exe`,
		fullPackage: `SolstoneJournal-${version}${suffix}-full.nupkg`,
		checksum: `${base}.sha256`,
		manifest: `${base}.manifest.json`,
	};
}
