# Universal Control Reconnect

[简体中文](README.zh-CN.md)

A small native macOS menu-bar app that attempts to recover an unresponsive Universal Control connection. It toggles only the Universal Control master switch in System Settings, then verifies that a new pointer-sharing session actually appears.

## Features

- One-click reconnect from the menu bar.
- Uses native Accessibility APIs; no simulated mouse or keyboard input.
- Changes only **Allow your pointer and keyboard to move between any nearby Mac or iPad**. The screen-edge and automatic-reconnect options are left untouched.
- Verifies a real `TargetConnect` session with a non-empty connected-device list instead of treating Bluetooth or peer-to-peer readiness as success.
- Works with any nearby Universal Control device; no device ID is hard-coded.
- Registers as a login item on launch.
- No third-party dependencies, network requests, analytics, or private Bluetooth APIs.

## Requirements

- macOS 13 or later.
- Two or more devices that already support Universal Control and meet Apple's system requirements.
- Accessibility permission for the app.

## Build and run

Install Apple's command-line developer tools with Swift 5.9 or later, clone the repository, and enter its directory. Then run:

```sh
./build-app.sh
```

The script runs the unit tests, creates a release build, packages `dist/通用控制重连.app`, includes the license, applies an ad-hoc signature, and opens the app.

To build without launching:

```sh
OPEN_APP=0 ./build-app.sh
```

On the first reconnect, grant access under **System Settings → Privacy & Security → Accessibility**. The app also provides menu commands that open Display settings and the Accessibility permission page.

## Use

1. Click the display icon in the menu bar.
2. Choose **一键重连** (Reconnect).
3. The app turns the Universal Control master switch off, waits 1.5 seconds, and turns it back on.
4. It checks local Universal Control logs for up to 60 seconds.
5. If no new session is detected, move the pointer through the screen edge toward the other device.

A successful status is shown only after both a `TargetConnect` event and a non-empty `Connected Devices IDS` entry are found. A reset without a verified session is not reported as connected.

## Privacy and security

The app runs entirely on your Mac. It invokes `/usr/bin/log show` to inspect recent local Universal Control messages and uses Accessibility APIs to operate the relevant System Settings controls. It does not transmit logs or settings.

The build script creates an ad-hoc signed app, not a Developer ID-signed or notarized distribution. For public binary releases, use your own Apple Developer signing and notarization workflow.

This project is not affiliated with or endorsed by Apple. Universal Control, Mac, iPad, and macOS are trademarks of Apple Inc.

## Development

```sh
swift test
swift build -c release
```

The real reset integration test is skipped by default because it changes a live system setting. See [CONTRIBUTING.md](CONTRIBUTING.md) before opting in.

## License

Starting with v1.0.1, this project is released under the [MIT + NO CLAUDE License (MITNC-1.0)](LICENSE). This is a source-available license, not OSI-approved open source: eligible users retain MIT-style rights, while Anthropic and other Excluded Parties receive no license. Releases up to and including v1.0.0 remain under the MIT License.

License text source: [the-shop/mitnc, pinned MITNC-1.0 text](https://github.com/the-shop/mitnc/blob/5230ebdd3ca877695d18482a0c079fd1074df595/LICENSE).
