# Release Process

The repository automates packaging after a maintainer pushes a version tag. The workflow never changes version numbers or creates a tag on your behalf.

## 1. Prepare the release

- Update `CFBundleShortVersionString` and `CFBundleVersion` in `Sources/UniversalControlReconnect/Info.plist`.
- Move relevant entries from `CHANGELOG.md`'s **Unreleased** section into the new version section.
- Update translations affected by user-visible changes.
- Confirm that no private logs, personal device names, or local paths are included.

## 2. Verify locally

```sh
./Scripts/check-public.sh
OPEN_APP=0 ./build-app.sh
```

The public check rejects ignored tracked files and common private information before tests run. The build script then runs unit tests, builds the release executable, packages and signs the app, and verifies the signature. The live system-reset integration test remains opt-in.

## 3. Commit and tag

Use an annotated tag prefixed with `v`:

```sh
git add .
git commit -m "chore: release vX.Y.Z"
git push origin main
git tag -a vX.Y.Z -m "Universal Control Reconnect X.Y.Z"
git push origin vX.Y.Z
```

## 4. Automatic publication

The Release workflow runs on macOS and:

1. Runs the full test and app build again.
2. Creates `UniversalControlReconnect-X.Y.Z-macos.zip`.
3. Creates a matching `.zip.sha256` file.
4. Publishes a GitHub Release with generated notes and both assets.

Do not reuse or move an existing tag. If publication fails, fix the underlying issue and publish a new patch version rather than silently replacing an artifact.

For ad-hoc signed builds, retain the release-note warning that the app is not Developer ID-signed or notarized.
