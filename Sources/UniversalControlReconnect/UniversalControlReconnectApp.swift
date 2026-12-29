import SwiftUI
import AppKit

@main
struct UniversalControlReconnectApp: App {
    @StateObject private var model: ReconnectModel
    @State private var loginItemMessage: String

    init() {
        _model = StateObject(wrappedValue: ReconnectModel(
            universalControl: AccessibilityMasterSwitchResetter(),
            connectionChecker: LogUniversalControlConnectionChecker(),
            sleeper: TaskSleepProvider()
        ))

        let message: String
        do {
            try enableLoginItem(service: MainAppLoginItemService())
            message = "开机自动启动已开启"
        } catch {
            message = "开机自动启动设置失败"
        }
        _loginItemMessage = State(initialValue: message)
    }

    var body: some Scene {
        MenuBarExtra(
            "通用控制重连",
            systemImage: model.isRunning ? "arrow.triangle.2.circlepath" : "display"
        ) {
            Button("一键重连") {
                Task { await model.reconnect() }
            }
            .disabled(model.isRunning)

            Text(model.statusText)
            Text(loginItemMessage)

            Button("打开显示器设置") {
                SystemSettingsOpener.openDisplays()
            }
            Button("打开辅助功能授权") {
                SystemSettingsOpener.openAccessibility()
            }

            Divider()
            Button("退出") {
                NSApplication.shared.terminate(nil)
            }
        }
        .menuBarExtraStyle(.menu)
        .commands {
            CommandGroup(after: .appInfo) {
                Button("一键重连") {
                    Task { await model.reconnect() }
                }
                .disabled(model.isRunning)
                Button(model.statusText) {}
                    .disabled(true)
            }
        }
    }
}
