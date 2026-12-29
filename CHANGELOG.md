# Changelog

All notable changes to Universal Control Reconnect are documented here.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project uses [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Eight-language README documentation with unified navigation, badges, quick starts, and FAQs.
- AI-generated project cover and fictional app usage illustrations, plus GitHub Social Preview.
- Latest Release and macOS ZIP download links throughout the documentation.
- Guided Bug report and Feature request forms with privacy checks.
- Security policy, Contributor Covenant Code of Conduct, and pull request template.
- Editor and Git text-normalization rules, CODEOWNERS, and GitHub Actions Dependabot updates.
- Tag-triggered release automation for future versions.
- Physical local-runtime isolation, compatibility links, and documented public/version boundaries.
- Pre-commit and CI enforcement for ignored files, common credentials, local identifiers, and tests.

### Changed

- GitHub repository documentation now includes direct downloads and release verification details.

## [1.0.1] - 2026-12-29

### Changed

- Adopted MIT + NO CLAUDE License (MITNC-1.0) from this release onward.
- Updated the app to version 1.0.1 (Build 2) and included the MITNC license in the app bundle.
- Releases up to and including v1.0.0 remain under the MIT License.

### Verified

- 16 unit tests passed; the live system-reset integration test remained opt-in and skipped by default.
- GitHub Actions passed for the release tag.
- The release ZIP passed extraction, signature, version, license, and SHA-256 verification.

## [1.0.0] - 2026-12-29

### Added

- Native macOS menu-bar one-click Universal Control reconnect.
- Accessibility-based master-switch reset without simulated mouse or keyboard input.
- Device-independent verification using `TargetConnect` and a non-empty `Connected Devices IDS` entry.
- Login-item registration, SwiftPM tests, build script, bilingual initial documentation, and MIT License.

[Unreleased]: https://github.com/soloproc/UniversalControlReconnect/compare/v1.0.1...HEAD
[1.0.1]: https://github.com/soloproc/UniversalControlReconnect/compare/v1.0.0...v1.0.1
[1.0.0]: https://github.com/soloproc/UniversalControlReconnect/releases/tag/v1.0.0
