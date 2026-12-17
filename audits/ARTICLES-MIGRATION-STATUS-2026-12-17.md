# Manuscript archive migration status — 17 December 2026

## Repository comparison
- Source: `parsasohrab1/articles-manuscripts`, default branch `main`, currently Public according to GitHub API.
- Destination: `parsasohrab1/articles-products-dev`, default branch `main`, currently Public according to GitHub API.
- Source tree entries: 4,575.
- Destination tree entries: 1,622.
- Paths missing from destination: 2,954.
- Shared paths with differing Git blob SHAs: 100.
- Shared identical paths: 1,521.

## Why migration was paused
The source README says manuscript files are unpublished and should not be copied into a public repository. Both repositories currently resolve as Public in GitHub metadata. Migrating the whole source into the destination would duplicate unpublished manuscripts in a second public repository. No files were copied and the source repository was not deleted.

The target repository's current tree lacks many manuscript files. GitHub's Git Data API rejected attempts to construct a destination tree using source-repository blob SHAs, since those Git objects do not exist in the target object database. The available GitHub connector can inspect text files but cannot download repository binary DOCX/PDF contents to re-upload them directly.

## Downstream dependency
`i-petro/.gitmodules` points the `articles/` submodule to `https://github.com/parsasohrab1/articles-manuscripts.git`. Deleting the source now would break this dependency and the manuscript archive shown by i-Petro.

## Safe next step
1. Make the destination repository Private (and preferably confirm the source repository's access restrictions).
2. Review the guarded script at `scripts/migrate-articles-manuscripts-snapshot.ps1`. It copies the complete tracked source `main` snapshot under `manuscripts-archive/articles-manuscripts-main`, checks file counts and SHA-256 hashes, generates a manifest, and pushes directly to destination `main`.
3. Repoint or replace the i-Petro `articles/` submodule with a tested archive strategy. A submodule cannot target a subdirectory within `articles-products-dev`; a dedicated archive repository or a documented API integration may be needed.
4. Only after a clean clone and full checksum verification of the new archive and i-Petro dashboard should repository deletion be considered. Deletion remains intentionally outside this script.
