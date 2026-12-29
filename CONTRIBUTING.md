# Contributing

Thank you for improving Universal Control Reconnect.

By participating in this project, you agree to follow the [Contributor Covenant Code of Conduct](CODE_OF_CONDUCT.md).

## Development setup

Use macOS 13 or later with Swift 5.9 or later. The package has no external dependencies.

```sh
swift test
swift build -c release
```

Run the complete local packaging check with:

```sh
OPEN_APP=0 ./build-app.sh
```

## Tests

Add or update XCTest coverage for behavior changes. Unit tests must not toggle real system settings.

The live integration test is intentionally opt-in:

```sh
RUN_UNIVERSAL_CONTROL_INTEGRATION=1 swift test --filter ReconnectIntegrationTests
```

It opens Display settings, toggles the real Universal Control master switch, and waits for a nearby device session. Only run it when you are prepared for that system change and the test runner has Accessibility permission.

## Project guidelines

- Keep the app native and dependency-free unless a dependency solves a substantial new problem.
- Do not hard-code a user's device ID, device name, home directory, credentials, or VPN/network configuration.
- Do not treat Bluetooth or peer-to-peer readiness as a verified pointer-sharing session.
- Only change the Universal Control master switch; preserve the other two options.
- Keep diagnostic dumps, internal notes, `.build`, `build`, and `dist` out of Git.
- Preserve the stable bundle identifier and designated requirement unless a release deliberately migrates signing identities.
- Follow the [Repository and Commit Constraints](docs/REPOSITORY.md) for local/public separation, hooks, and release rules.

## Releases

Maintainers can find versioning, verification, tagging, and automated publication instructions in the [Release Process](docs/RELEASING.md).

## Pull requests

Explain the user-visible problem, the change, and how you verified it. Include test output for behavioral changes. Do not include private logs or personal device identifiers in issues, commits, or pull requests.

By contributing, you agree that your contributions are licensed under the MIT + NO CLAUDE License (MITNC-1.0). Releases up to and including v1.0.0 remain under the MIT License.
