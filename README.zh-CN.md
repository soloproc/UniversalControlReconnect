# 通用控制重连

[English](README.md)

一个原生 macOS 顶栏工具，用于尝试恢复失效的通用控制连接。它只重置“通用控制”主开关，并确认系统确实建立了新的穿屏会话，而不是把蓝牙或点对点连接就绪误报为成功。

## 功能

- 顶栏“一键重连”。
- 使用原生辅助功能 API，不模拟鼠标或键盘输入。
- 只切换“允许指针和键盘在附近的 Mac 或 iPad 之间移动”，不修改屏幕边缘连接和自动重新连接选项。
- 同时验证 `TargetConnect` 和非空 `Connected Devices IDS`，并支持任意对端设备 ID。
- 启动时注册登录项。
- 无第三方依赖、网络请求、统计分析或私有蓝牙 API。

## 环境要求

- macOS 13 或更高版本。
- 对端设备本身支持通用控制，并满足 Apple 的系统要求。
- 允许 App 使用“辅助功能”。

## 编译并运行

安装 Apple 命令行开发工具（Swift 5.9 或更高版本），克隆仓库并进入项目目录，然后执行：

```sh
./build-app.sh
```

脚本会运行单元测试、构建 Release 版本、生成 `dist/通用控制重连.app`、附带许可证、进行 ad-hoc 签名并打开 App。

只构建、不启动：

```sh
OPEN_APP=0 ./build-app.sh
```

首次重连时，请在“系统设置 → 隐私与安全性 → 辅助功能”中允许本工具。顶栏菜单也提供“打开显示器设置”和“打开辅助功能授权”。

## 使用方法

1. 点击顶栏显示器图标。
2. 选择“一键重连”。
3. 工具关闭通用控制主开关，等待 1.5 秒后重新开启。
4. 随后最多用 60 秒检查本机通用控制日志。
5. 如果没有检测到新会话，请将指针推向另一台设备所在方向的屏幕边缘。

只有本次操作后出现 `TargetConnect` 和非空 `Connected Devices IDS`，状态才会显示成功；仅完成开关重置不会误报“已连接”。

## 隐私与安全

所有操作均在本机完成。工具调用 `/usr/bin/log show` 读取近期通用控制日志，并通过辅助功能 API 操作系统设置中的相关控件，不会上传日志或设置。

构建脚本生成的是 ad-hoc 签名应用，不是 Developer ID 签名或公证版本。如需公开发布二进制文件，请使用你自己的 Apple Developer 签名和公证流程。

本项目与 Apple 无隶属或背书关系。Universal Control、Mac、iPad 和 macOS 是 Apple Inc. 的商标。

## 开发

```sh
swift test
swift build -c release
```

真实重置集成测试默认跳过，因为它会更改当前系统设置。启用前请阅读 [CONTRIBUTING.md](CONTRIBUTING.md)。

## 许可证

从 v1.0.1 起，本项目基于 [MIT + NO CLAUDE License（MITNC-1.0）](LICENSE)发布。它是“源码可用”许可证，不再符合 OSI 对“开源”的定义：符合条件的用户保留 MIT 式权利，而 Anthropic 及其他被排除方不获得许可。v1.0.0 及之前版本仍按 MIT 许可证授权。

许可证文本来源：[the-shop/mitnc 的 MITNC-1.0 固定版本](https://github.com/the-shop/mitnc/blob/5230ebdd3ca877695d18482a0c079fd1074df595/LICENSE)。
