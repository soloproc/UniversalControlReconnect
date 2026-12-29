<div align="center">

![AI が生成した Universal Control Reconnect のプロジェクトカバー](../assets/github-cover.png)

# Universal Control Reconnect

**macOS で応答しない Universal Control 接続をワンクリックで復旧します。**

[![テスト](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml/badge.svg)](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml)
[![最新リリース](https://img.shields.io/github/v/release/soloproc/UniversalControlReconnect)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![macOS ZIP をダウンロード](https://img.shields.io/badge/download-macOS%20ZIP-34D058?logo=apple&logoColor=white)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![macOS 13+](https://img.shields.io/badge/macOS-13%2B-000000?logo=apple&logoColor=white)](../../README.md)
[![Swift 5.9+](https://img.shields.io/badge/Swift-5.9%2B-F05138?logo=swift&logoColor=white)](https://www.swift.org/)
[![ライセンス: MITNC-1.0](https://img.shields.io/badge/license-MITNC--1.0-blue)](../../LICENSE)

[English](../../README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md)

</div>

Universal Control のマスタースイッチだけをリセットし、ポインター共有セッションが実際に確立されたことを確認する、ネイティブな macOS メニューバーアプリです。Bluetooth や P2P の準備完了を接続成功と誤って報告しません。

![AI が生成した Universal Control Reconnect メニューの概念図](../assets/app-preview.png)

<p align="center"><sub>AI 生成の概念イラストであり、実際のスクリーンショットではありません。デバイス名と画面内のデータはすべて架空です。</sub></p>

## 特徴

- メニューバーからワンクリックで再接続。
- マウスやキーボード入力をシミュレートせず、ネイティブのアクセシビリティ API を使用。
- 「ポインターとキーボードが近くの Mac または iPad 間を移動することを許可」のみを切り替え、他の 2 つの設定は変更しません。
- `TargetConnect` と空でない `Connected Devices IDS` の両方を確認。
- デバイス名や ID をハードコードせず、サードパーティ依存関係、ネットワーク要求、解析、非公開 Bluetooth API もありません。
- ログイン時に起動するログイン項目として登録されます。

## 必要環境

- macOS 13 以降。
- Universal Control をサポートし、Apple のシステム要件を満たすデバイス。
- アプリへのアクセシビリティ権限。
- ソースからビルドする場合は、Apple コマンドライン開発者ツールと Swift 5.9 以降。

## クイックスタート

**[最新の macOS リリースをダウンロード](https://github.com/soloproc/UniversalControlReconnect/releases/latest)**

ソースからビルドする場合：

```sh
git clone https://github.com/soloproc/UniversalControlReconnect.git
cd UniversalControlReconnect
./build-app.sh
```

スクリプトはユニットテストと Release ビルドを実行し、`dist/通用控制重连.app` を作成して、ライセンス同梱、ad-hoc 署名、署名検証後にアプリを開きます。

起動せずにビルドする場合：

```sh
OPEN_APP=0 ./build-app.sh
```

初回の再接続時に、「システム設定 → プライバシーとセキュリティ → アクセシビリティ」でアプリを許可してください。

## 仕組み

1. Universal Control のマスタースイッチをオフにし、1.5 秒待ってオンに戻します。
2. 最大 60 秒間、ローカルの Universal Control ログを確認します。
3. `TargetConnect` と空でない接続デバイスリストが見つかった場合のみ成功を表示します。

新しいセッションが検出されない場合は、もう一方のデバイスがある方向の画面端へポインターを移動してください。リセットの完了だけでは接続済みと報告されません。

## プライバシーとセキュリティ

すべての処理は Mac 上で行われます。`/usr/bin/log show` で最近のローカルログを読み、アクセシビリティ API で関連設定を操作します。ログ、設定、デバイス情報を送信しません。

ビルドスクリプトが生成するのは **ad-hoc 署名**アプリであり、Developer ID 署名や公証済み配布物ではありません。公開バイナリには適切な Apple Developer 署名と公証を使用してください。

このプロジェクトは Apple との提携または Apple の承認を受けたものではありません。Universal Control、Mac、iPad、macOS は Apple Inc. の商標です。

## FAQ

### なぜアクセシビリティ権限が必要ですか？

システム設定内の Universal Control マスタースイッチを検出して操作するためです。マウス移動やキー入力の注入は行いません。

### Bluetooth、VPN、ネットワーク設定を変更しますか？

いいえ。現在の実装はマスタースイッチのリセットとローカルログの読み取りだけを行います。

## 開発

```sh
swift test
swift build -c release
```

実機リセットの統合テストは、実際のシステム設定を変更するためデフォルトでスキップされます。有効にする前に[コントリビューションガイド](../../CONTRIBUTING.md)をご覧ください。

英語版が正規のドキュメントです。既存翻訳の改善や `docs/i18n/` への新規翻訳を歓迎します。

## 貢献とサポート

- [コントリビューションガイド](../../CONTRIBUTING.md)をお読みください。
- 不具合は[バグ報告フォーム](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=bug_report.yml)から報告してください。
- 機能提案は[機能リクエストフォーム](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=feature_request.yml)から送信してください。
- [セキュリティポリシー](../../SECURITY.md)、[行動規範](../../CODE_OF_CONDUCT.md)、[変更履歴](../../CHANGELOG.md)、[リリース手順](../RELEASING.md)、[リポジトリとコミットの規則](../REPOSITORY.md)もご覧ください。
- 再現手順とテスト出力を含め、個人のデバイス名、識別子、非公開ログは削除してください。

## ライセンス

**v1.0.1** 以降は [MIT + NO CLAUDE License（MITNC-1.0）](../../LICENSE)で提供されます。これはソースアベイラブルライセンスであり、OSI 承認のオープンソースライセンスではありません。**v1.0.0** 以前は MIT License のままです。

ライセンス原文：[the-shop/mitnc の固定 MITNC-1.0 テキスト](https://github.com/the-shop/mitnc/blob/5230ebdd3ca877695d18482a0c079fd1074df595/LICENSE)。
