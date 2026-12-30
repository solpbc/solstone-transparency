# AGENTS.md

sol pbc's transparency evidence-plane verifier, publisher, protocol schemas, and trust-portal source. `CLAUDE.md` and `GEMINI.md` are symlinks to this file, so there is one source of truth for every agent working in this repository.

## What this is, right now

**Status: the read-side legacy verifier/model exists; a read-only HTML presentation layer exists under `src/portal/`; it is deployed at `trust.solstone.app` (`worker.ts` wires `src/portal` over a model built by `make build-model` immediately before deploy).** `src/legacy/` fetches the existing historical (v1) release-transparency register, verifies each record (minisign signature, hash-chain linkage, schema shape), and builds a typed, already-verified model of the register: see that directory's own module comments for the exact contract. `src/portal/` renders that model as server-side HTML. The v1 implementation is read-only. `src/v2/` and `bin/` implement TUF repository construction, DSSE records and authorization, conditional publication, and release verification. Tests use synthetic keys; production signing and publishing credentials must remain outside this repository. `src/v2view/` is the portal's build-time view of the v2 register: `make build-model` verifies the v2 repository from a pinned root file (`protocol/tuf-root.json`) and writes `model-v2.generated.json` beside the v1 model; with no pinned root the portal says nothing about v2; a repository that does not verify is shown as unverified, and never as a fabricated register. See [`README.md`](README.md) for the current install/run/test instructions.

## English copy

English on the portal lives in `i18n/catalog/`. A new or changed sentence is a catalog message with its `meta/` sidecar, regenerated with the compiler pinned in `i18n/compiler.json`, as `i18n/README.md` describes. Page and portal code pass an id, not a sentence. Verifier command output stays English on purpose, in `src/v2/verify-cli.ts` and `bin/verify-release.ts`.

## Repo layout

| Path | Purpose |
|---|---|
| `src/` | Library entry point (`index.ts`) and CLI implementation (`cli.ts`) |
| `src/legacy/` | Read-side v1 legacy adapter/verifier and typed portal model; fetches, verifies, and models the existing historical register |
| `src/portal/` | Read-only server-rendered HTML over `PortalModel`. Served at `trust.solstone.app`, wired in by `worker.ts`. |
| `src/v2/` | TUF and DSSE verification, repository signing, encrypted ceremony keys, release records, conditional publication, and timestamp refresh. Publication is separate from artifact delivery. |
| `src/v2view/` | The portal's build-time view of the v2 register: runs the `src/v2/` client from a pinned root, verifies records against the TUF-authenticated policy, and writes `model-v2.generated.json`. Imported by the build only; `worker.ts` embeds its output and imports only its types. |
| `bin/` | `solstone-transparency.ts` and operator entry points; consult each command’s `--help` |
| `protocol/` | Public evidence-record and predicate documents, plus conformance fixtures. Read its `README.md` and the licensing note in [`CONTRIBUTING.md`](CONTRIBUTING.md) before adding anything here. |

## Build system

```bash
make install   # bun install --frozen-lockfile
make test      # bun test
make ci        # lint, format check, typecheck, test: the pre-commit gate
make format    # auto-fix formatting
make clean     # remove node_modules and caches
```

Toolchain is [Bun](https://bun.sh) 1.x. TypeScript with `tsc --noEmit` handles types, Biome handles lint and format, `bun test` runs tests. Run `make ci` before every commit; it is the whole gate.

## Engineering principles for this repository

- **Open source is the product, not a distribution strategy.** Anyone should be able to verify this project's claims without taking sol pbc's word for them. A verification system whose verifier nobody can read defeats its own purpose, so every consequential behavior lives here in the open, not behind a private service.
- **No hidden dependencies on proprietary infrastructure.** The verifier and the portal must stay buildable and runnable by a third party with no relationship to sol pbc.
- **Do not build ahead of what's approved.** This repository implements only what has an approved contract. New evidence types, verification paths and portal routes each land as their own reviewed change against an actual approved contract, not speculatively.
- **Fail loud, never silently.** Surface an error as an error. Don't swallow an exception, default to "unknown" quietly, or log something nobody reads. A verifier that treats "could not check" the same as "passed" is worse than having no verifier at all.
- **Keep verification states distinct.** Failing to verify, verifying something false, and never checking at all are three separate outcomes. Collapsing any two of them into one signal would be the most damaging bug this project could ship, since its whole purpose is that a clean result means something specific.
- **Every claim needs provenance.** Whatever this project asserts about a record has to trace back to the exact evidence and check that produced it. A signed fact and something merely inferred are not interchangeable, and neither should be presented as the other.
- **Treat dependencies as attack surface.** Prefer zero runtime dependencies where the task allows it, as this repository currently does. Before adding one that's genuinely needed, read its actual license text yourself rather than trusting a package-manager metadata field, and keep the tree small.
- **Test behaviour, not design.** Do not write tests that enforce design choices such as copy, casing, punctuation or color.
- **Vendor client-side assets.** Anything this project eventually serves to a browser should be downloaded and committed at a pinned version, served from sol pbc's own infrastructure. Never load a script live from a third-party CDN.
- **No CI/CD on GitHub, no exception.** This is absolute, not a preference: no `.github/workflows/` for tests, linting, or releases, ever. A pull request adding a workflow file gets declined regardless of what it does.
- **Never commit a secret.** No API token, signing key, credential, or `.env` file ever enters this repository or its history, in a commit, a test fixture, or a captured log line. This repository never contains a real signing or publishing credential. Any key that shows up in code or fixtures is synthetic, generated for the test, and clearly marked as such.

## No data about real people, in any form

This repository, and everything it will grow into, deals only in sol pbc's own build artifacts: version strings, filenames, byte counts, hashes, signatures, timestamps, and sol pbc's own statements about its own publication state. It never accepts data about a real person, device, account, or visit, whether that's a journal, an owner identifier, an access log, or anything derived from one.

The prohibition applies to every contribution, including temporary debugging inputs:

- **No data about a real person may enter this repository at any stage.** Not as collection, input, processing, storage, a test fixture, output, a log line, telemetry, analytics, or observability data, and not as a de-identified, anonymized, aggregated, pseudonymized, or encrypted derivative either. Transforming the data doesn't change what it is.
- **No production access log, ever, in any form**, including as a debugging input or a test fixture. Someone visiting a sol pbc web surface is a real person, and the record of that visit is real-person data.
- **Every fixture and test key in this repository is wholly synthetic.** No fixture is a copy, sample, or derivative of real evidence that was actually published, and no test key is ever a real signing key.

If you're unsure whether something you're about to add qualifies, treat it as if it does, and ask before committing it.

## Safety rails

- Never add a `.github/workflows/` file, for any reason.
- Never commit a real credential, signing key, or `.env` file. `.env` is gitignored from the first commit; keep it that way.
- Never add data about a real person, in any form, per the section above.
- Never add analytics, tracking pixels, third-party scripts, cookies, or visitor instrumentation anywhere in this repository, now or later. The surface this repository supports exists specifically to be trusted without tracking the people who check it.
- A pull request touching a path `CODEOWNERS` protects needs that owner's review before it can merge. That includes `protocol/` and `.github/CODEOWNERS` itself. Don't route around it.
- Do not add sample "evidence," parsing, verification, or routing logic speculatively. A change that needs one of those needs its own approved scope first.

## Local conventions

- `src/index.ts` is the library entry point, `src/cli.ts` implements the CLI, and `bin/solstone-transparency.ts` is the thin executable that wires the two together. Tests live beside the code they test (`*.test.ts`) and run with `bun test`.
- Every `.ts` source file, but not docs, config, generated files, or vendored files, carries an SPDX header immediately after any shebang:

  ```typescript
  // SPDX-License-Identifier: AGPL-3.0-only
  // Copyright (c) 2026 sol pbc
  ```
- "Done" means the change's own acceptance criteria are demonstrated and `make ci` is green, not merely that the build passes.
