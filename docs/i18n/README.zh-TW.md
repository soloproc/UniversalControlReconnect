<div align="center">

![AI 生成的通用控制重連專案封面](../assets/github-cover.png)

# 通用控制重連

**在 macOS 上一鍵恢復失效的通用控制連線。**

[![測試狀態](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml/badge.svg)](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml)
[![最新 Release](https://img.shields.io/github/v/release/soloproc/UniversalControlReconnect)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![下載 macOS ZIP](https://img.shields.io/badge/download-macOS%20ZIP-34D058?logo=apple&logoColor=white)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![macOS 13+](https://img.shields.io/badge/macOS-13%2B-000000?logo=apple&logoColor=white)](../../README.md)
[![Swift 5.9+](https://img.shields.io/badge/Swift-5.9%2B-F05138?logo=swift&logoColor=white)](https://www.swift.org/)
[![授權條款：MITNC-1.0](https://img.shields.io/badge/license-MITNC--1.0-blue)](../../LICENSE)

[English](../../README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md)

</div>

這是一個原生 macOS 選單列工具，只重置「通用控制」主開關，並確認系統確實建立新的跨螢幕工作階段，不會把藍牙或點對點連線就緒誤報為成功。

![AI 生成的通用控制重連選單概念示意圖](../assets/app-preview.png)

<p align="center"><sub>AI 生成的概念示意圖，並非真實截圖；所有裝置名稱與介面資料均為虛構。</sub></p>

## 功能

- 選單列「一鍵重連」。
- 使用原生輔助使用 API，不模擬滑鼠或鍵盤輸入。
- 只切換「允許指標和鍵盤在附近的 Mac 或 iPad 之間移動」，不修改另外兩項設定。
- 同時驗證 `TargetConnect` 和非空白 `Connected Devices IDS`。
- 不綁定裝置名稱或 ID，亦無第三方相依套件、網路請求、分析或私有藍牙 API。
- 啟動時註冊登入項目。

## 環境需求

- macOS 13 或更新版本。
- 裝置支援通用控制並符合 Apple 的系統需求。
- 允許 App 使用「輔助使用」。
- 從原始碼建置需要 Apple 命令列開發工具與 Swift 5.9 或更新版本。

## 快速開始

**[下載最新 macOS Release](https://github.com/soloproc/UniversalControlReconnect/releases/latest)**

從原始碼建置：

```sh
git clone https://github.com/soloproc/UniversalControlReconnect.git
cd UniversalControlReconnect
./build-app.sh
```

腳本會執行單元測試、建置 Release 版本、產生 `dist/通用控制重連.app`、附上授權條款、完成 ad-hoc 簽名與驗證，然後開啟 App。

僅建置而不啟動：

```sh
OPEN_APP=0 ./build-app.sh
```

首次重連時，請在「系統設定 → 隱私權與安全性 → 輔助使用」中允許本工具。

## 運作方式

1. 關閉通用控制主開關，等待 1.5 秒後重新開啟。
2. 最多用 60 秒檢查近期本機通用控制日誌。
3. 只有出現 `TargetConnect` 和非空白裝置清單才顯示成功。

若未偵測到新工作階段，請將指標推向另一台裝置方向的螢幕邊緣。僅完成開關重置不會被回報為已驗證連線。

## 隱私與安全

所有操作均在本機完成。工具呼叫 `/usr/bin/log show` 讀取近期日誌，並透過輔助使用 API 操作相關設定，不會上傳日誌、設定或裝置資訊。

建置腳本產生的是 **ad-hoc 簽名**應用程式，並非 Developer ID 簽名或公證版本。公開發布二進位檔時，應採用適當的 Apple Developer 簽名與公證流程。

本專案與 Apple 無隸屬或背書關係。Universal Control、Mac、iPad 和 macOS 是 Apple Inc. 的商標。

## 常見問題

### 為何需要「輔助使用」權限？

工具透過原生輔助使用 API 尋找並操作通用控制主開關，不會注入滑鼠移動或鍵盤輸入。

### 會修改藍牙、VPN 或網路設定嗎？

不會。目前實作只重置通用控制主開關，並讀取本機通用控制日誌。

## 開發

```sh
swift test
swift build -c release
```

真實重置整合測試預設跳過，因為它會修改目前系統設定。啟用前請閱讀[貢獻指南](../../CONTRIBUTING.md)。

英文文件是維護基準，歡迎改進翻譯或在 `docs/i18n/` 新增語言。

## 貢獻與支援

- 閱讀[貢獻指南](../../CONTRIBUTING.md)。
- 使用 [Bug 回報表單](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=bug_report.yml) 回報問題。
- 使用[功能建議表單](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=feature_request.yml)提出建議。
- 閱讀[安全政策](../../SECURITY.md)、[行為準則](../../CODE_OF_CONDUCT.md)、[變更日誌](../../CHANGELOG.md)、[發布流程](../RELEASING.md)和[倉庫與提交規則](../REPOSITORY.md)。
- 提供可重現步驟與測試輸出時，請移除個人裝置名稱、識別碼與隱私日誌。

## 授權條款

從 **v1.0.1** 起，本專案採用 [MIT + NO CLAUDE License（MITNC-1.0）](../../LICENSE)。這是「原始碼可用」授權條款，不符合 OSI 對「開放原始碼」的定義。**v1.0.0** 及之前版本仍採用 MIT 授權條款。

條款文本來源：[the-shop/mitnc 的 MITNC-1.0 固定版本](https://github.com/the-shop/mitnc/blob/5230ebdd3ca877695d18482a0c079fd1074df595/LICENSE)。
