<div align="center">

![AI-generated Universal Control Reconnect project cover](docs/assets/github-cover.png)

# Universal Control Reconnect

**One-click recovery for unresponsive Universal Control connections on macOS.**

[![Tests](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml/badge.svg)](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml)
[![Latest release](https://img.shields.io/github/v/release/soloproc/UniversalControlReconnect)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![Download for macOS](https://img.shields.io/badge/download-macOS%20ZIP-34D058?logo=apple&logoColor=white)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![macOS 13+](https://img.shields.io/badge/macOS-13%2B-000000?logo=apple&logoColor=white)](https://github.com/soloproc/UniversalControlReconnect)
[![Swift 5.9+](https://img.shields.io/badge/Swift-5.9%2B-F05138?logo=swift&logoColor=white)](https://www.swift.org/)
[![License: MITNC-1.0](https://img.shields.io/badge/license-MITNC--1.0-blue)](LICENSE)

[English](README.md) · [简体中文](docs/i18n/README.zh-CN.md) · [繁體中文](docs/i18n/README.zh-TW.md) · [日本語](docs/i18n/README.ja.md) · [한국어](docs/i18n/README.ko.md) · [Español](docs/i18n/README.es.md) · [Français](docs/i18n/README.fr.md) · [Deutsch](docs/i18n/README.de.md)

</div>

A native macOS menu-bar app that resets only the Universal Control master switch and verifies that a real pointer-sharing session appears. It does not mistake Bluetooth or peer-to-peer readiness for a successful connection.

![AI-generated concept illustration of the Universal Control Reconnect menu](docs/assets/app-preview.png)

<p align="center"><sub>AI-generated concept illustration, not a real screenshot. All device names and interface data are fictional.</sub></p>

## Contents

- [Features](#features)
- [Requirements](#requirements)
- [Quick Start](#quick-start)
- [How It Works](#how-it-works)
- [Privacy and Security](#privacy-and-security)
- [FAQ](#faq)
- [Development](#development)
- [Contributing and Support](#contributing-and-support)
- [License](#license)

## Features

- **One-click reconnect** from the macOS menu bar.
- **Native Accessibility automation** without simulated mouse or keyboard input.
- **Narrow system impact:** changes only *Allow your pointer and keyboard to move between any nearby Mac or iPad*; the screen-edge and automatic-reconnect options remain untouched.
- **Real session verification:** requires both `TargetConnect` and a non-empty `Connected Devices IDS` entry.
- **Device-independent:** no hard-coded device names or IDs.
- **Local and dependency-free:** no third-party packages, network requests, analytics, or private Bluetooth APIs.
- **Login item:** registers itself to launch at login.

## Requirements

- macOS 13 or later.
- Devices that support Universal Control and meet Apple's system requirements.
- Accessibility permission for the app.
- Apple command-line developer tools with Swift 5.9 or later to build from source.

## Quick Start

**[Download the latest macOS release](https://github.com/soloproc/UniversalControlReconnect/releases/latest)**

To build from source:

```sh
git clone https://github.com/soloproc/UniversalControlReconnect.git
cd UniversalControlReconnect
./build-app.sh
```

The script runs unit tests, builds the release executable, packages `dist/通用控制重连.app`, includes the license, applies an ad-hoc signature, verifies the signature, and opens the app.

To build without launching:

```sh
OPEN_APP=0 ./build-app.sh
```

On the first reconnect, allow the app under **System Settings → Privacy & Security → Accessibility**. Menu commands are also provided to open Display settings and the Accessibility permission page.

## How It Works

| Stage | Behavior |
| --- | --- |
| 1. Reset | Turns the Universal Control master switch off, waits 1.5 seconds, and turns it back on. |
| 2. Verify | Checks recent local Universal Control logs for up to 60 seconds. |
| 3. Report | Shows success only after a `TargetConnect` event and a non-empty connected-device list. |

If no new session is detected, move the pointer through the screen edge toward the other device. Completing the reset alone is never reported as a verified connection.

## Privacy and Security

The app runs entirely on your Mac. It invokes `/usr/bin/log show` to inspect recent local Universal Control messages and uses Accessibility APIs to operate the relevant System Settings controls. It does not transmit logs, settings, or device information.

The build script creates an **ad-hoc signed** app, not a Developer ID-signed or notarized distribution. Public binary releases should use an appropriate Apple Developer signing and notarization workflow.

This project is not affiliated with or endorsed by Apple. Universal Control, Mac, iPad, and macOS are trademarks of Apple Inc.

## FAQ

### Why does the app need Accessibility permission?

It uses native Accessibility APIs to find and operate the Universal Control master switch in System Settings. It does not inject mouse movement or keystrokes.

### Does it modify Bluetooth, VPN, or network settings?

No. The current implementation resets only the Universal Control master switch and reads local Universal Control logs.

### Can independent developers use their preferred tools?

The MITNC-1.0 license preserves independent third-party licensees' choice of tools for their own non-Anthropic purposes. Read [LICENSE](LICENSE) for the complete terms and exclusions.

## Development

```sh
swift test
swift build -c release
```

The live reset integration test is skipped by default because it changes a real system setting. See [CONTRIBUTING.md](CONTRIBUTING.md) before opting in.

English is the canonical documentation source. Translation improvements and new translations are welcome under `docs/i18n/`.

## Contributing and Support

- Read the [Contributing Guide](CONTRIBUTING.md).
- Report bugs using the [Bug report form](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=bug_report.yml).
- Request features using the [Feature request form](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=feature_request.yml).
- Read the [Security policy](SECURITY.md), [Code of Conduct](CODE_OF_CONDUCT.md), [Changelog](CHANGELOG.md), [Release process](docs/RELEASING.md), and [Repository rules](docs/REPOSITORY.md).
- Include reproducible steps and test output, but remove personal device names, identifiers, and private logs.

## License

Starting with **v1.0.1**, the project is available under the [MIT + NO CLAUDE License (MITNC-1.0)](LICENSE). This is a source-available license, not OSI-approved open source. Releases up to and including **v1.0.0** remain under the MIT License.

License text source: [the-shop/mitnc, pinned MITNC-1.0 text](https://github.com/the-shop/mitnc/blob/5230ebdd3ca877695d18482a0c079fd1074df595/LICENSE).
