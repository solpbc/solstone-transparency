// SPDX-License-Identifier: AGPL-3.0-only
// Copyright (c) 2026 sol pbc

import { afterEach, beforeEach, describe, expect, test } from "bun:test";
import { mkdtemp, readFile, readdir, rm, writeFile } from "node:fs/promises";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { publishRepository } from "./publish-cli";
import { RELEASE_RECORD_SCHEMA } from "./records/release-record";
import { generateSyntheticKeySet } from "./tuf/keyset";
import { targetStoragePath } from "./tuf/target-storage";
import { verifyRepository } from "./verify-cli";

describe("publish-cli and end-to-end TUF round-trip", () => {
	let testDir: string;
	let keysPath: string;
	let artifactsPath: string;
	const dummyPolicyHex = "a".repeat(64);

	beforeEach(async () => {
		testDir = await mkdtemp(join(tmpdir(), "solstone-publish-test-"));
		keysPath = join(testDir, "keys.json");
		artifactsPath = join(testDir, "artifacts.json");

		const keysJson = await generateSyntheticKeySet();
		await writeFile(keysPath, JSON.stringify(keysJson));

		const artifacts = {
			_comment: ["Release evidence fixture"],
			schema: RELEASE_RECORD_SCHEMA,
			product: "journal",
			version: "1.0.23",
			artifacts: [
				{
					url: "https://transparency.solstone.app/releases/solstone-journal/v/1.0.23/journal-1.0.23.tar.gz",
					length: 1234,
					sha256: "b".repeat(64),
				},
			],
			does_prove: ["sol pbc built and published this artifact"],
			does_not_prove: ["defect-free"],
		};
		await writeFile(artifactsPath, JSON.stringify(artifacts));
	});

	afterEach(async () => {
		await rm(testDir, { recursive: true, force: true });
	});

	test("fails closed on missing or malformed artifacts file", async () => {
		const outDir = join(testDir, "out-bad-art");
		const code = await publishRepository({
			artifactsPath: join(testDir, "nonexistent.json"),
			product: "journal",
			keysPath,
			policySha256: dummyPolicyHex,
			outDir,
		});
		expect(code).toBe(1);
		expect(await readdir(testDir)).not.toContain("out-bad-art");
	});

	test("fails closed on unknown product name", async () => {
		const outDir = join(testDir, "out-bad-prod");
		const code = await publishRepository({
			artifactsPath,
			product: "macos",
			keysPath,
			policySha256: dummyPolicyHex,
			outDir,
		});
		expect(code).toBe(1);
		expect(await readdir(testDir)).not.toContain("out-bad-prod");
	});

	test("fails closed on invalid policy-sha256 format", async () => {
		const outDir = join(testDir, "out-bad-policy");
		const code = await publishRepository({
			artifactsPath,
			product: "journal",
			keysPath,
			policySha256: "not-64-hex-chars",
			outDir,
		});
		expect(code).toBe(1);
		expect(await readdir(testDir)).not.toContain("out-bad-policy");
	});

	test("fails closed on missing or malformed keys file", async () => {
		const outDir = join(testDir, "out-bad-keys");
		const badKeysPath = join(testDir, "bad-keys.json");
		await writeFile(badKeysPath, JSON.stringify({ invalid: true }));
		const code = await publishRepository({
			artifactsPath,
			product: "journal",
			keysPath: badKeysPath,
			policySha256: dummyPolicyHex,
			outDir,
		});
		expect(code).toBe(1);
		expect(await readdir(testDir)).not.toContain("out-bad-keys");
	});
	test("malformed private-key JSON never appears in CLI diagnostics", async () => {
		const marker = "synthetic-private-key-marker";
		await writeFile(keysPath, `{${marker}`);
		const child = Bun.spawn(
			[
				"bun",
				"bin/solstone-transparency.ts",
				"publish-v2",
				"--artifacts",
				artifactsPath,
				"--product",
				"journal",
				"--keys",
				keysPath,
				"--policy-sha256",
				dummyPolicyHex,
				"--out",
				join(testDir, "refused-output"),
			],
			{ stdout: "pipe", stderr: "pipe" },
		);
		const [code, stdout, stderr] = await Promise.all([
			child.exited,
			new Response(child.stdout).text(),
			new Response(child.stderr).text(),
		]);
		expect(code).toBe(1);
		expect(stdout + stderr).not.toContain(marker);
		expect(stderr).toContain("could not read or parse keys file");
		expect(await readdir(testDir)).not.toContain("refused-output");
	});

	test("AC 7 & AC 8: publishes v2 TUF repository and verifies end-to-end via verify-v2", async () => {
		const outDir = join(testDir, "out-repo");
		const now = new Date();

		const exitCode = await publishRepository({
			artifactsPath,
			product: "journal",
			keysPath,
			policySha256: dummyPolicyHex,
			outDir,
			now,
		});
		expect(exitCode).toBe(0);

		// Confirm metadata directory has expected TUF files
		const metadataFiles = await readdir(join(outDir, "metadata"));
		expect(metadataFiles).toContain("1.root.json");
		expect(metadataFiles).toContain("1.targets.json");
		expect(metadataFiles).toContain("1.snapshot.json");
		expect(metadataFiles).toContain("timestamp.json");
		expect(metadataFiles).toContain("1.targets-software.json");
		expect(metadataFiles).toContain("1.targets-legacy.json");

		// Confirm targets directory has target payloads
		const softwareMetadata = JSON.parse(
			await readFile(
				join(outDir, "metadata", "1.targets-software.json"),
				"utf-8",
			),
		) as {
			signed: { targets: Record<string, { hashes: { sha256: string } }> };
		};
		const legacyMetadata = JSON.parse(
			await readFile(
				join(outDir, "metadata", "1.targets-legacy.json"),
				"utf-8",
			),
		) as {
			signed: { targets: Record<string, { hashes: { sha256: string } }> };
		};
		const releaseTargetPath = "software/journal/1.0.23/release-record.json";
		const migrationTargetPath = "legacy/journal/migration-manifest.json";
		const releaseStoragePath = targetStoragePath(releaseTargetPath, {
			sha256:
				softwareMetadata.signed.targets[releaseTargetPath]?.hashes.sha256 ?? "",
			consistentSnapshot: true,
		});
		const migrationStoragePath = targetStoragePath(migrationTargetPath, {
			sha256:
				legacyMetadata.signed.targets[migrationTargetPath]?.hashes.sha256 ?? "",
			consistentSnapshot: true,
		});
		if (!releaseStoragePath.ok || !migrationStoragePath.ok) {
			throw new Error("published target storage path derivation failed");
		}
		const releaseRecordPath = join(outDir, "targets", releaseStoragePath.value);
		const migrationManifestPath = join(
			outDir,
			"targets",
			migrationStoragePath.value,
		);
		const releaseContent = await readFile(releaseRecordPath, "utf-8");
		const migrationContent = await readFile(migrationManifestPath, "utf-8");
		expect(JSON.parse(releaseContent).schema).toBe(
			"solstone-transparency/evidence-record/v1",
		);
		expect(JSON.parse(migrationContent).schema).toBe(
			"solstone-transparency/evidence-record/v1",
		);

		// Spin up local HTTP server classifying metadata vs target URLs
		const server = Bun.serve({
			port: 0,
			async fetch(req) {
				const url = new URL(req.url);
				const pathname = decodeURIComponent(url.pathname);
				let filePath: string;
				if (pathname.startsWith("/metadata/")) {
					const rel = pathname.slice("/metadata/".length);
					filePath = join(outDir, "metadata", rel);
				} else if (pathname.startsWith("/targets/")) {
					const rel = pathname.slice("/targets/".length);
					filePath = join(outDir, "targets", rel);
				} else {
					return new Response("Not Found", { status: 404 });
				}
				try {
					const content = await readFile(filePath);
					return new Response(content, {
						status: 200,
						headers: { "Content-Type": "application/json" },
					});
				} catch {
					return new Response("Not Found", { status: 404 });
				}
			},
		});

		const storePath = join(testDir, "trust-store.json");
		const serverBase = `http://localhost:${server.port}`;

		/**
		 * Note: This proves TUF-level target resolution, hash-matching, and role-signature
		 * acceptance end-to-end, not the DSSE envelope's own policy authorization (which
		 * is verified in the dedicated DSSE test in build-evidence-record.test.ts).
		 * Here --policy-sha256 is a placeholder digest, and verify-v2 checks TUF metadata and target digests.
		 */
		const verifyCode = await verifyRepository({
			metadataBase: `${serverBase}/metadata`,
			targetsBase: `${serverBase}/targets`,
			rootPath: join(outDir, "metadata", "1.root.json"),
			storePath,
			json: true,
		});

		server.stop();
		expect(verifyCode).toBe(0);
	});

	test("fails closed on historical component_transitions release predicate", async () => {
		const outDir = join(testDir, "out-bad-transitions");
		const badArtifactsPath = join(testDir, "artifacts-historical.json");
		const badArtifacts = {
			_comment: ["Release evidence fixture"],
			schema: RELEASE_RECORD_SCHEMA,
			product: "journal",
			version: "1.0.23",
			artifacts: [
				{
					url: "https://transparency.solstone.app/releases/solstone-journal/v/1.0.23/journal-1.0.23.tar.gz",
					length: 1234,
					sha256: "b".repeat(64),
				},
			],
			component_targets: ["linux-x86_64"],
			components: [
				{
					target: "linux-x86_64",
					id: "alpha",
					version: "1.0.0",
					delivery: "bundled",
					source: "https://example.invalid/alpha",
					inputs: [{ name: "alpha.tar.gz", sha256: "1".repeat(64) }],
					members: [{ path: "bin/alpha", sha256: "2".repeat(64) }],
				},
			],
			component_baseline: "1.0.22",
			component_transitions: [
				{
					target: "linux-x86_64",
					id: "alpha",
					from: "runtime-downloaded",
					to: "bundled",
				},
			],
			does_prove: ["sol pbc built and published this artifact"],
			does_not_prove: ["defect-free"],
		};
		await writeFile(badArtifactsPath, JSON.stringify(badArtifacts));
		const code = await publishRepository({
			artifactsPath: badArtifactsPath,
			product: "journal",
			keysPath,
			policySha256: dummyPolicyHex,
			outDir,
		});
		expect(code).toBe(1);
		expect(await readdir(testDir)).not.toContain("out-bad-transitions");
	});

	test("publishes v2 with component declaration preserved in target evidence record", async () => {
		const outDir = join(testDir, "out-repo-changes");
		const changesArtifactsPath = join(testDir, "artifacts-changes.json");
		const declaredChanges = [
			{
				target: "linux-x86_64",
				id: "alpha",
				from: {
					version: "0.9.0",
					delivery: "bundled",
					source: "https://example.invalid/alpha-old",
					inputs: [{ name: "alpha.tar.gz", sha256: "1".repeat(64) }],
					members: [{ path: "bin/alpha", sha256: "2".repeat(64) }],
				},
				to: {
					version: "1.0.0",
					delivery: "bundled",
					source: "https://example.invalid/alpha",
					inputs: [{ name: "alpha.tar.gz", sha256: "1".repeat(64) }],
					members: [{ path: "bin/alpha", sha256: "2".repeat(64) }],
				},
			},
		];
		const artifactsWithChanges = {
			build_inputs: [
				{
					target: "linux-x86_64",
					name: "SOLSTONE_MICROSOFT_CLIENT_ID",
					value: "fixture",
				},
			],
			_comment: ["Release evidence fixture with component changes"],
			schema: RELEASE_RECORD_SCHEMA,
			product: "journal",
			version: "1.0.23",
			artifacts: [
				{
					url: "https://transparency.solstone.app/releases/solstone-journal/v/1.0.23/journal-1.0.23.tar.gz",
					length: 1234,
					sha256: "b".repeat(64),
				},
			],
			component_targets: ["linux-x86_64"],
			components: [
				{
					target: "linux-x86_64",
					id: "alpha",
					version: "1.0.0",
					delivery: "bundled",
					source: "https://example.invalid/alpha",
					inputs: [{ name: "alpha.tar.gz", sha256: "1".repeat(64) }],
					members: [{ path: "bin/alpha", sha256: "2".repeat(64) }],
				},
			],
			component_baseline: "1.0.22",
			component_changes: declaredChanges,
			does_prove: ["sol pbc built and published this artifact"],
			does_not_prove: ["defect-free"],
		};
		await writeFile(changesArtifactsPath, JSON.stringify(artifactsWithChanges));
		const code = await publishRepository({
			artifactsPath: changesArtifactsPath,
			product: "journal",
			keysPath,
			policySha256: dummyPolicyHex,
			outDir,
		});
		expect(code).toBe(0);

		const softwareMetadata = JSON.parse(
			await readFile(
				join(outDir, "metadata", "1.targets-software.json"),
				"utf-8",
			),
		) as {
			signed: { targets: Record<string, { hashes: { sha256: string } }> };
		};
		const releaseTargetPath = "software/journal/1.0.23/release-record.json";
		const releaseStoragePath = targetStoragePath(releaseTargetPath, {
			sha256:
				softwareMetadata.signed.targets[releaseTargetPath]?.hashes.sha256 ?? "",
			consistentSnapshot: true,
		});
		if (!releaseStoragePath.ok) {
			throw new Error("published target storage path derivation failed");
		}
		const releaseRecordPath = join(outDir, "targets", releaseStoragePath.value);
		const releaseContent = await readFile(releaseRecordPath, "utf-8");
		const evidenceRecord = JSON.parse(releaseContent);
		const statement = JSON.parse(atob(evidenceRecord.envelope.payload));
		expect(statement.predicate.build_inputs).toEqual(
			artifactsWithChanges.build_inputs,
		);
		expect(statement.predicate.component_changes).toEqual(declaredChanges);
		expect(statement.predicate.component_transitions).toBeUndefined();
	});
});
