<div align="center">

![AI 生成的通用控制重连项目封面](../assets/github-cover.png)

# 通用控制重连

**在 macOS 上一键恢复失效的通用控制连接。**

[![测试状态](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml/badge.svg)](https://github.com/soloproc/UniversalControlReconnect/actions/workflows/tests.yml)
[![最新 Release](https://img.shields.io/github/v/release/soloproc/UniversalControlReconnect)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![下载 macOS ZIP](https://img.shields.io/badge/download-macOS%20ZIP-34D058?logo=apple&logoColor=white)](https://github.com/soloproc/UniversalControlReconnect/releases/latest)
[![macOS 13+](https://img.shields.io/badge/macOS-13%2B-000000?logo=apple&logoColor=white)](../../README.md)
[![Swift 5.9+](https://img.shields.io/badge/Swift-5.9%2B-F05138?logo=swift&logoColor=white)](https://www.swift.org/)
[![许可证：MITNC-1.0](https://img.shields.io/badge/license-MITNC--1.0-blue)](../../LICENSE)

[English](../../README.md) · [简体中文](README.zh-CN.md) · [繁體中文](README.zh-TW.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Español](README.es.md) · [Français](README.fr.md) · [Deutsch](README.de.md)

</div>

一个原生 macOS 顶栏工具，只重置“通用控制”主开关，并确认系统确实建立了新的穿屏会话，不会把蓝牙或点对点连接就绪误报为成功。

![AI 生成的通用控制重连菜单概念示意图](../assets/app-preview.png)

<p align="center"><sub>AI 生成的概念示意图，并非真实截图；所有设备名称和界面数据均为虚构。</sub></p>

## 目录

- [功能](#功能)
- [环境要求](#环境要求)
- [快速开始](#快速开始)
- [工作原理](#工作原理)
- [隐私与安全](#隐私与安全)
- [常见问题](#常见问题)
- [开发](#开发)
- [贡献与支持](#贡献与支持)
- [许可证](#许可证)

## 功能

- 顶栏“一键重连”。
- 使用原生辅助功能 API，不模拟鼠标或键盘输入。
- 只切换“允许指针和键盘在附近的 Mac 或 iPad 之间移动”，不修改另外两项设置。
- 同时验证 `TargetConnect` 和非空 `Connected Devices IDS`。
- 不绑定设备名称或设备 ID。
- 无第三方依赖、网络请求、统计分析或私有蓝牙 API。
- 启动时注册登录项。

## 环境要求

- macOS 13 或更高版本。
- 设备支持通用控制并满足 Apple 的系统要求。
- 允许 App 使用“辅助功能”。
- 从源码构建需要 Apple 命令行开发工具和 Swift 5.9 或更高版本。

## 快速开始

**[下载最新 macOS Release](https://github.com/soloproc/UniversalControlReconnect/releases/latest)**

从源码构建：

```sh
git clone https://github.com/soloproc/UniversalControlReconnect.git
cd UniversalControlReconnect
./build-app.sh
```

脚本会运行单元测试、构建 Release 版本、生成 `dist/通用控制重连.app`、附带许可证、进行 ad-hoc 签名、验证签名并打开 App。

只构建、不启动：

```sh
OPEN_APP=0 ./build-app.sh
```

首次重连时，请在“系统设置 → 隐私与安全性 → 辅助功能”中允许本工具。菜单也提供“打开显示器设置”和“打开辅助功能授权”。

## 工作原理

| 阶段 | 行为 |
| --- | --- |
| 1. 重置 | 关闭通用控制主开关，等待 1.5 秒后重新开启。 |
| 2. 验证 | 最多用 60 秒检查近期本机通用控制日志。 |
| 3. 反馈 | 只有出现 `TargetConnect` 和非空设备列表才显示成功。 |

如果没有检测到新会话，请将指针推向另一台设备所在方向的屏幕边缘。仅完成开关重置不会被报告为已验证连接。

## 隐私与安全

所有操作均在本机完成。工具调用 `/usr/bin/log show` 读取近期通用控制日志，并通过辅助功能 API 操作系统设置中的相关控件，不会上传日志、设置或设备信息。

构建脚本生成的是 **ad-hoc 签名**应用，不是 Developer ID 签名或公证版本。公开二进制发布应采用合适的 Apple Developer 签名和公证流程。

本项目与 Apple 无隶属或背书关系。Universal Control、Mac、iPad 和 macOS 是 Apple Inc. 的商标。

## 常见问题

### 为什么需要“辅助功能”权限？

工具通过原生辅助功能 API 查找并操作通用控制主开关，不会注入鼠标移动或键盘输入。

### 会修改蓝牙、VPN 或网络设置吗？

不会。当前实现只重置通用控制主开关，并读取本机通用控制日志。

### 独立开发者可以选择自己的工具吗？

MITNC-1.0 允许独立第三方被许可人为自己的非 Anthropic 目的选择工具。完整条款和排除范围请参阅 [LICENSE](../../LICENSE)。

## 开发

```sh
swift test
swift build -c release
```

真实重置集成测试默认跳过，因为它会修改当前系统设置。启用前请阅读[贡献指南](../../CONTRIBUTING.md)。

英文文档是维护基准。欢迎改进现有翻译或在 `docs/i18n/` 中新增语言。

## 贡献与支持

- 阅读[贡献指南](../../CONTRIBUTING.md)。
- 使用 [Bug 报告表单](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=bug_report.yml) 报告问题。
- 使用[功能建议表单](https://github.com/soloproc/UniversalControlReconnect/issues/new?template=feature_request.yml)提出建议。
- 阅读[安全政策](../../SECURITY.md)、[行为准则](../../CODE_OF_CONDUCT.md)、[变更日志](../../CHANGELOG.md)、[发布流程](../RELEASING.md)和[仓库与提交规则](../REPOSITORY.md)。
- 请提供可复现步骤和测试输出，并移除个人设备名称、标识符和隐私日志。

## 许可证

从 **v1.0.1** 起，本项目基于 [MIT + NO CLAUDE License（MITNC-1.0）](../../LICENSE)发布。它是“源码可用”许可证，不再符合 OSI 对“开源”的定义。**v1.0.0** 及之前版本仍按 MIT 许可证授权。

许可证文本来源：[the-shop/mitnc 的 MITNC-1.0 固定版本](https://github.com/the-shop/mitnc/blob/5230ebdd3ca877695d18482a0c079fd1074df595/LICENSE)。
