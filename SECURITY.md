# Security Policy

## Supported versions

Security fixes target the latest commit on `main` and the latest published release. Older releases may not receive backports. Update to the latest release before reporting a problem that may already be fixed.

## Report a vulnerability privately

Use [GitHub private vulnerability reporting](https://github.com/soloproc/UniversalControlReconnect/security/advisories/new).

**Do not open a public issue for a suspected vulnerability.** Include:

- The affected version and macOS release.
- A minimal, safe reproduction.
- The potential impact and any suggested mitigation.
- Only redacted logs; never include account names, personal device IDs, tokens, or unrelated system data.

Reports are reviewed on a best-effort basis. No fixed response or remediation time is guaranteed. Please allow the maintainers to investigate and release a fix before public disclosure.

## Security-sensitive areas

- Accessibility permission and native System Settings automation.
- Universal Control master-switch state and preservation of the other two options.
- Local `/usr/bin/log show` output and accidental disclosure of device identifiers.
- Ad-hoc code signing, release packaging, and download integrity.
- Login-item registration and local system side effects.

## Safe research

Test only devices and settings you own or are authorized to change. Do not use the project to access another person's device, inject input, bypass permission prompts, or weaken macOS security controls.

For ordinary bugs that have no security impact, use the [Bug report form](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=bug_report.yml).
