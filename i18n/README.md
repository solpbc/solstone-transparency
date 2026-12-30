# Trust portal string catalog

The portal owns its English source in `catalog/`. Production ships `en-US`, `de`, `es-419`, `fr`, `hi`, `id`, `it`, `ja`, `ko`, `mr`, `my`, `pt-BR`, `te`, `th`, `vi` and `zh-Hans`.
The generated module is `generated/esm/transparency/`. The Worker renders that
module. No request fetches a catalog.

Regenerate with the catalog compiler from solstone-journal, at the revision
recorded in `compiler.json`:

```sh
I18N_COMPILER=/path/to/i18n-catalog bun scripts/i18n.mjs
make test
```

For source edits, follow the compiler's `tools/i18n/README.md` instructions for
source locks, sidecar revisions and permanent identities before regenerating.
`make test` checks source ids, rendered English, and the committed hashes of
the catalog, the pin and the generated files. Build and test use committed
output and do not need the compiler or network access to render text.

The compiler replaces only a directory it created. This tree keeps no
destination marker, so the script regenerates into an empty directory and then
puts the result in place. `generated/esm/transparency/api.d.mts` is kept by
hand. The script restores it. The destination marker is not committed.
`catalog-table.ts` is also kept by hand. The sync test checks it against the
catalog. It is not compiler output.

Verifier command output stays English on purpose, in `src/v2/verify-cli.ts`
and `bin/verify-release.ts`. Messages under `trust.verify.*` are catalogued
and are not called from portal or command code.

Fluent isolation stays off for left-to-right locales, and verifier shell command
helpers pass `{ isolating: false }` for all locales. `i18n/lookup.ts` negotiates
the request's `Accept-Language` against `PACKAGED_LOCALES`, falling back to
`en-US`. Adding another language requires registry membership, a reviewed catalog,
regenerating the module and updating the expected locale list in
`src/catalog.test.ts`.

## Draft locales

Any future draft locale registered in the pinned locale registry (`tier: "draft"`; `development` released, `production` withheld) keeps its draft translations in `catalog/translations/<locale>.ftl` (or sharded files under `catalog/translations/<locale>/`), and production builds exclude it. The fifteen translated locales (`de`, `es-419`, `fr`, `hi`, `id`, `it`, `ja`, `ko`, `mr`, `my`, `pt-BR`, `te`, `th`, `vi` and `zh-Hans`) are released in production alongside `en-US`. Unapproved legal and statutory messages stay absent from translation files for draft and ordinary release locales and fall back to English in development and production builds. When editing English prose, run `i18n-catalog lock i18n/catalog` to refresh `source-lock.json`, copy each changed `source` hash into its sidecar `source_revision`, and do not pass `--acknowledge <locale>` for any locale whose translation you have not updated: leaving prior acknowledgments untouched marks edited entries stale until a translator updates them.
