# solstone-transparency

This repository contains the verifier and publisher code, public protocol schemas, and trust-portal source for sol pbc's public trust and transparency surface.

**Status: a read-side legacy verifier and a read-only HTML presentation layer, deployed at `trust.solstone.app`. Signed journal release records are published under `transparency.solstone.app/v2/targets/`, and the signed metadata under `/v2/metadata/` lists which releases have one.** `src/legacy/` reads the existing historical (v1) release-transparency register, verifies each record's minisign signature and hash-chain linkage, and builds a typed model of what it found. `src/portal/` renders that already-verified model as server-side HTML (home, software index, per-product history, per-release detail, verify, keys, about, whitepapers, not-found). It does not re-verify, re-fetch, or publish. `src/v2view/` is the portal's build-time view of the v2 register: `make build-model` verifies the v2 repository from a pinned root file and writes a second model beside the v1 one; with no pinned root the portal says nothing about v2; a repository that does not verify is shown as unverified, and never as a fabricated register. The v1 records are historical records of what sol pbc published; this code does not claim they are current, reproducible, or a complete account of every release.

## Install

```bash
make install
```

Requires [Bun](https://bun.sh) 1.x.

## Run

```bash
bun run bin/solstone-transparency.ts --help
```

## v2 tools

The v2 tools build signed repositories, prepare release records, publish bytes conditionally, and verify records against their artifact URLs. A successful release check establishes the recorded bytes and signing authority; it does not establish software safety or reproducibility.

Start with an independently obtained root file:

```bash
bun bin/verify-release.ts --root /path/to/trusted-root.json \
  --product journal --version VERSION --json
bun bin/audit-v2.ts --root /path/to/trusted-root.json --json
```

`--store` is optional and off by default on `verify-release`, `audit-v2`, and `verify-v2`. Without it, trust lives only in that process's memory, so `--root` is checked and authoritative on every run -- this is the recommended way to run these commands, including repeatedly against the same repository. Pass `--store FILE` only to deliberately persist a trust store across invocations at that exact path; once you do, a later run reusing that path trusts the store's already-accepted root over whatever `--root` you give it, so a reused path is never the right choice for auditing an independently obtained root.

Both commands default to the production `/v2/metadata/` and `/v2/targets/` bases. Supply `--metadata-base` and `--targets-base` explicitly for another repository. `audit-v2` checks configured delivery heads; it does not enumerate every historical release. Its `--lanes` option accepts a JSON array of `{product, latestUrl, format}`, where `format` is `version-line` or `github-release`.

The root pin is `protocol/tuf-root.json`; if it is not present, no v2 root has been pinned. A root downloaded beside the metadata is not an independent trust anchor. [Protocol documents](protocol/README.md) describe the record and predicate formats.

To add a release, use `release prepare` with a local copy of the authenticated repository, its independently obtained root, and the expected SHA256 of its current `metadata/timestamp.json`. The signing input contains exactly `targets-software`, `snapshot`, `timestamp`, and `producer.release`; root, top-level targets, and unrelated keys are refused. The command retains existing records and prepares a new repository in a fresh output directory. It verifies that repository before writing `publication-manifest.json`, which describes the changed files for `publish-transaction`.

For `release prepare`, `timestamp refresh`, and `metadata renew`, `--keys` names a JSON object mapping the required role names to encrypted PKCS#8 file paths, resolved from the current working directory. For example, a timestamp refresh uses `{"timestamp":"/path/to/timestamp.enc.pem"}`. Plaintext key files and JSON containing private-key bytes are refused. Each public key and its identifier are derived from the decrypted private key in memory.

`journal-artifacts` measures the explicitly supplied journal distribution files and emits the JSON accepted by `release prepare --release-record`. Run it only after the distribution's own signing and verification checks. Use `timestamp refresh` to renew the timestamp, or `metadata renew ROLE` to renew another non-root role and its dependent metadata. These preparation commands write locally; use the publication transaction to upload their changed bytes. Run the main command with `--help` for the input formats.

| Command | Purpose |
|---|---|
| `bun bin/tuf-ceremony.ts --help` | Build and re-verify a repository using encrypted PKCS#8 keys and an explicit passphrase provider or terminal prompts |
| `bun bin/root-renew.ts --help` | Prepare a renewal, sign it in separate one-key invocations, and merge the threshold signatures |
| `bun bin/journal-artifacts.ts --help` | Measure journal distribution files against their manifests and construct release input |
| `bun bin/publish-transaction.ts --help` | Publish a verified candidate with conditional writes, timestamp last, and a durable receipt; supports `--dry-run` |
| `bun bin/timestamp-rail.ts --help` | Authenticate the repository, refresh only its timestamp, and report failures through configured alert arguments |
| `bun bin/discovery.ts --help` | Derive discovery fields from a supplied root envelope |
| `bun bin/protocol-documents.ts --help` | Write the predicate-type and record-schema documents the identifiers resolve to, with a publish set |

The ceremony, detached signing, and preparation commands accept `--passphrase-provider MODULE`. This selects trusted local code whose default export receives an encrypted key's path and returns `Promise<Buffer>` containing its passphrase. The reader takes ownership of that buffer and clears it after use. Without the option, the terminal adapter prompts without echo. Providers determine how to obtain the secret; no vault layout is assumed by the public tool. Keep passphrase values out of command arguments and environment variables.

The ceremony defaults to a single-key root. Detached renewal signs and merges against the existing root's declared threshold, including a multi-key root. Renewal keeps the existing keys and role assignments; changed-key rotation is not supported by this command.

The [timestamp service](systemd/solstone-transparency-timestamp.service) and [calendar timer](systemd/solstone-transparency-timestamp.timer) are templates. Configure and exercise the job against the intended repository before enabling it. The repository ships neither credentials nor an enabled timer.

An optional read-only network conformance check walks the journal migration constructor's actual output, first rejecting a tampered response:

```bash
bun bin/check-migration-constructor.ts --live
```

## Published documents

sol pbc's security whitepaper on confidential processing is published here. `public/static/confidential-processing-whitepaper.pdf` is always the current version. It is served at `https://trust.solstone.app/static/confidential-processing-whitepaper.pdf`. The portal's home page links that address, and the paper prints it in its own citation block.

Every public version also keeps its own address, `/static/confidential-processing-whitepaper-v<version>.pdf`, and `https://trust.solstone.app/whitepapers/` lists them all with their dates and SHA-256 digests. That list is `WHITEPAPER_VERSIONS` in `src/portal/whitepapers.ts`.

To publish a new version:

1. Copy the new PDF, exactly as it was approved, to both `confidential-processing-whitepaper.pdf` and `confidential-processing-whitepaper-v<version>.pdf` in `public/static/`. Don't re-render, compress or edit it here.
2. Leave the older versions' files as they are. The outgoing version already has its own file, and a published version's bytes never change.
3. Add the new version as the first row of `WHITEPAPER_VERSIONS`. Take its SHA-256 from the approval, not from the file you copied, so that `make test` compares the two.
4. If the title changed, change `trust.page.confidentialprocessingwhitepaper` and `trust.whitepapers.papertitle` in `i18n/catalog/` to match, as `i18n/README.md` describes. The title stays in English, so change it in every translation file too.
5. Run `make ci` and commit. Run `make build-model`, check that it reports the v2 model as `verified`, then run `wrangler deploy`. Don't use `make deploy` for this: it deploys even when the model isn't verified.
6. Fetch both addresses and check that the sha256 of the served bytes matches the committed file. For a few minutes after a deploy some reads can still return the previous version, so repeat them until they settle.

## Test

```bash
make test
```

`make ci` runs the full gate: lint, format check, type check, and test.

## Repository layout

| Path | What's here |
|------|-------------|
| `src/` | The library entry point and CLI implementation |
| `src/legacy/` | Read-side v1 verifier and typed portal model |
| `src/portal/` | Read-only HTML renderer; served at `trust.solstone.app` by `worker.ts` |
| `src/v2view/` | Build-time view of the v2 register from a pinned root; writes the second model the portal embeds |
| `src/v2/` | TUF metadata, DSSE policy and records, publication, and release verification |
| `bin/` | CLI entry points and operator tools |
| `protocol/` | Public evidence-record and predicate documents for independent verifiers. See [`protocol/README.md`](protocol/README.md). |

## License

AGPL-3.0-only, including `protocol/`. See [`LICENSE`](LICENSE) for the full text and [`CONTRIBUTING.md`](CONTRIBUTING.md) for contribution terms.

"solstone" is a trademark of sol pbc. This license does not grant rights to use the solstone name or marks.
