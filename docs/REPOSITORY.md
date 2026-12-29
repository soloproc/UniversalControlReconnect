# Repository and Commit Constraints

This repository separates **public source and releases** from **machine-specific runtime state**. The split is enforced locally and in GitHub Actions.

## Public GitHub content

The public repository contains only:

- Swift sources and XCTest files.
- SwiftPM metadata and the app build script.
- Public documentation, translations, and generated artwork.
- GitHub workflows, issue forms, and community-health files.
- Repository-wide formatting and commit-check scripts.

Never force-add an ignored path. The pre-commit hook and CI reject tracked files that match local-only ignore rules.

## Local-only runtime

Actual machine files live under `.local-runtime/`. Compatibility links preserve the existing development paths:

| Development path | Actual local storage | Purpose |
| --- | --- | --- |
| `.build` | `.local-runtime/swiftpm` | SwiftPM build state |
| `build` | `.local-runtime/build` | Legacy local app builds |
| `dist` | `.local-runtime/dist` | Running app, release ZIPs, and notes |
| `diagnostics` | `.local-runtime/diagnostics` | Local diagnostic output |
| `docs/superpowers` | `.local-runtime/docs/superpowers` | Internal plans and specs |
| `.local-archive` | `.local-runtime/archive` | Archived experiments and validation data |

The compatibility links are ignored too. They are conveniences for this machine, not public source.

## Version model

- **`main`**: public, reviewable source. Documentation and maintenance changes may be newer than the latest release tag.
- **Local app**: a machine-specific build that may differ from `main` while work is in progress. It is not a public release merely because it runs locally.
- **App version**: `CFBundleShortVersionString` and the integer `CFBundleVersion` in `Sources/UniversalControlReconnect/Info.plist`.
- **Git tag**: an immutable annotated `vX.Y.Z` tag pointing to the exact source to be released.
- **GitHub Release**: publication created by the tag workflow, with a macOS ZIP and SHA-256 file built from that tag.
- **Release source archive**: always reflects the tag, not later documentation commits on `main`.

Releases up to and including `v1.0.0` remain MIT-licensed. `v1.0.1` and later use MITNC-1.0.

## Commit rules

1. Keep each commit small and scoped. Use Conventional Commit prefixes such as `feat`, `fix`, `docs`, `test`, `refactor`, `ci`, `build`, or `chore`.
2. Stage intended paths explicitly. Do not use `git add -f` to bypass ignore rules.
3. Run `git status --short --ignored` and inspect what is public before staging.
4. Run `./Scripts/check-public.sh`. It checks ignored tracked files, staged whitespace, common credential patterns, the local private denylist, app metadata, and unit tests.
5. Keep the repository-local author email set to the GitHub `noreply` address.
6. Do not commit compiled apps, ZIPs, diagnostic dumps, private logs, personal device names, account data, home-directory paths, or credentials.
7. Do not amend or force-push published commits. Do not move or reuse release tags.
8. `main` must remain buildable after every push. Use a feature branch for substantial or risky work, and merge only after checks pass.

## Enable the local hook

The hook is versioned so it can be reviewed. Activate it once per clone:

```sh
git config core.hooksPath .githooks
```

The hook runs `./Scripts/check-public.sh` before every commit.

## Private local denylist

Machine-specific names and identifiers belong in `.local-runtime/forbidden-patterns.txt`, one literal value per line. This file is ignored and must never be committed. If it exists, the check script rejects any of those values in tracked public files without publishing the values themselves.

## Release commits

Before a release, update the app version, build number, and changelog, then run the complete packaging check:

```sh
OPEN_APP=0 ./build-app.sh
```

Push `main`, create an annotated `vX.Y.Z` tag, and push that tag. The Release workflow repeats the public checks, tests, signing, packaging, checksum generation, and publication. Never replace an existing release artifact silently; publish a new patch version instead.
