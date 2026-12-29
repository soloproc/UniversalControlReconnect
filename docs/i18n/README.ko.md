<div align="center">

![AI로 생성한 Universal Control Reconnect 프로젝트 커버](../assets/github-cover.png)

# Universal Control Reconnect

**macOS에서 응답하지 않는 유니버설 컨트롤 연결을 한 번의 클릭으로 복구합니다.**

[![테스트](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml/badge.svg)](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml)
[![최신 릴리스](https://img.shields.io/github/v/release/soloproc/UniversalControlReconnect)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![macOS ZIP 다운로드](https://img.shields.io/badge/download-macOS%20ZIP-34D058?logo=apple&logoColor=white)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![macOS 13+](https://img.shields.io/badge/macOS-13%2B-000000?logo=apple&logoColor=white)](../../README.md)
[![Swift 5.9+](https://img.shields.io/badge/Swift-5.9%2B-F05138?logo=swift&logoColor=white)](https://www.swift.org/)
[![라이선스: MITNC-1.0](https://img.shields.io/badge/license-MITNC--1.0-blue)](../../LICENSE)

[English](../../README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md)

</div>

유니버설 컨트롤 마스터 스위치만 재설정하고 실제 포인터 공유 세션이 생성되었는지 확인하는 네이티브 macOS 메뉴 막대 앱입니다. Bluetooth 또는 P2P 준비 상태를 연결 성공으로 잘못 표시하지 않습니다.

![AI로 생성한 Universal Control Reconnect 메뉴 개념 그림](../assets/app-preview.png)

<p align="center"><sub>AI로 생성한 개념 이미지이며 실제 스크린샷이 아닙니다. 모든 기기 이름과 화면 데이터는 가상입니다.</sub></p>

## 주요 기능

- 메뉴 막대에서 원클릭 재연결.
- 마우스나 키보드 입력을 시뮬레이션하지 않고 네이티브 손쉬운 사용 API 사용.
- “포인터와 키보드가 근처의 Mac 또는 iPad 사이에서 이동하도록 허용”만 전환하며 나머지 두 설정은 변경하지 않음.
- `TargetConnect`와 비어 있지 않은 `Connected Devices IDS`를 모두 확인.
- 기기 이름이나 ID를 하드코딩하지 않으며 타사 종속성, 네트워크 요청, 분석, 비공개 Bluetooth API가 없음.
- 로그인 시 실행되는 로그인 항목으로 등록.

## 요구 사항

- macOS 13 이상.
- 유니버설 컨트롤을 지원하고 Apple 시스템 요구 사항을 충족하는 기기.
- 앱에 손쉬운 사용 권한 허용.
- 소스에서 빌드하려면 Apple 명령어 도구와 Swift 5.9 이상.

## 빠른 시작

**[최신 macOS 릴리스 다운로드](https://github.com/soloproc/UniversalControlReconnect/releases/latest)**

소스에서 빌드하려면:

```sh
git clone https://github.com/soloproc/UniversalControlReconnect.git
cd UniversalControlReconnect
./build-app.sh
```

스크립트는 단위 테스트와 Release 빌드를 실행하고 `dist/通用控制重连.app`을 생성한 후 라이선스 포함, ad-hoc 서명과 검증을 거쳐 앱을 엽니다.

실행하지 않고 빌드만 하려면:

```sh
OPEN_APP=0 ./build-app.sh
```

첫 재연결 시 “시스템 설정 → 개인정보 보호 및 보안 → 손쉬운 사용”에서 앱을 허용하세요.

## 작동 방식

1. 유니버설 컨트롤 마스터 스위치를 끄고 1.5초 후 다시 켭니다.
2. 최대 60초 동안 최근 로컬 유니버설 컨트롤 로그를 확인합니다.
3. `TargetConnect`와 비어 있지 않은 연결 기기 목록이 있을 때만 성공을 표시합니다.

새 세션이 감지되지 않으면 다른 기기가 있는 방향의 화면 가장자리로 포인터를 이동하세요. 재설정만 완료되었다고 연결된 것으로 표시하지 않습니다.

## 개인정보 보호 및 보안

모든 작업은 Mac에서 로컬로 수행됩니다. `/usr/bin/log show`로 최근 로그를 읽고 손쉬운 사용 API로 관련 설정을 제어하며 로그, 설정, 기기 정보를 전송하지 않습니다.

빌드 스크립트는 Developer ID 서명 또는 공증된 배포본이 아닌 **ad-hoc 서명** 앱을 생성합니다. 공개 바이너리 배포에는 적절한 Apple Developer 서명 및 공증 절차를 사용해야 합니다.

이 프로젝트는 Apple과 제휴하거나 Apple의 보증을 받지 않습니다. Universal Control, Mac, iPad 및 macOS는 Apple Inc.의 상표입니다.

## FAQ

### 손쉬운 사용 권한이 필요한 이유는 무엇인가요?

시스템 설정에서 유니버설 컨트롤 마스터 스위치를 찾고 제어하기 위해서입니다. 마우스 이동이나 키 입력을 주입하지 않습니다.

### Bluetooth, VPN 또는 네트워크 설정을 변경하나요?

아니요. 현재 구현은 마스터 스위치 재설정과 로컬 유니버설 컨트롤 로그 읽기만 수행합니다.

## 개발

```sh
swift test
swift build -c release
```

실제 재설정 통합 테스트는 실제 시스템 설정을 변경하므로 기본적으로 건너뜁니다. 활성화하기 전에 [기여 가이드](../../CONTRIBUTING.md)를 읽으세요.

영어 문서가 기준이며 기존 번역 개선과 `docs/i18n/`의 새로운 번역을 환영합니다.

## 기여 및 지원

- [기여 가이드](../../CONTRIBUTING.md)를 읽어주세요.
- 버그는 [버그 보고 양식](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=bug_report.yml)으로 보고하세요.
- 기능 제안은 [기능 요청 양식](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=feature_request.yml)으로 보내주세요.
- [보안 정책](../../SECURITY.md), [행동 강령](../../CODE_OF_CONDUCT.md), [변경 로그](../../CHANGELOG.md), [릴리스 절차](../RELEASING.md), [저장소 및 커밋 규칙](../REPOSITORY.md)도 확인하세요.
- 재현 단계와 테스트 출력을 포함하되 개인 기기 이름, 식별자, 비공개 로그는 제거하세요.

## 라이선스

**v1.0.1**부터 [MIT + NO CLAUDE License(MITNC-1.0)](../../LICENSE)로 제공됩니다. 이는 소스 가용(source-available) 라이선스이며 OSI 승인 오픈 소스 라이선스가 아닙니다. **v1.0.0** 이하 버전은 MIT License를 유지합니다.

라이선스 원문: [the-shop/mitnc의 고정된 MITNC-1.0 텍스트](https://github.com/the-shop/mitnc/blob/5230ebdd3ca877695d18482a0c079fd1074df595/LICENSE).
