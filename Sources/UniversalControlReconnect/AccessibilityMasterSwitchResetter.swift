import AppKit
import ApplicationServices
import CoreGraphics

public enum UniversalControlResetError: LocalizedError {
    case accessibilityPermissionRequired
    case settingsUnavailable
    case advancedButtonNotFound(String)
    case advancedSheetNotFound
    case masterSwitchNotFound
    case actionFailed(Int32)
    case stateDidNotChange(Bool)

    public var errorDescription: String? {
        switch self {
        case .accessibilityPermissionRequired:
            return "请先在“系统设置 → 隐私与安全性 → 辅助功能”中允许“通用控制重连”，再点击一键重连"
        case .settingsUnavailable:
            return "无法启动系统设置"
        case .advancedButtonNotFound(let details):
            return "找不到显示器设置中的“高级…”按钮（\(details)）"
        case .advancedSheetNotFound:
            return "无法打开显示器高级设置"
        case .masterSwitchNotFound:
            return "找不到通用控制主开关，未更改任何设置"
        case .actionFailed(let code):
            return "系统开关操作失败（\(code)），已尝试恢复主开关"
        case .stateDidNotChange(let expected):
            return "主开关未能恢复为\(expected ? "开启" : "关闭")状态"
        }
    }
}

public final class AccessibilityMasterSwitchResetter: UniversalControlResetting, @unchecked Sendable {
    private static let masterLabel = "允许指针和键盘在附近的Mac或iPad之间移动"

    public init() {}

    public func resetMasterSwitch() async throws {
        try await Task.detached(priority: .userInitiated) {
            try self.performReset()
        }.value
    }

    static func matchingCheckboxIndex(labelRect: CGRect, checkboxRects: [CGRect]) -> Int? {
        let matches = checkboxRects.indices.filter { index in
            let checkbox = checkboxRects[index]
            return checkbox.minX >= labelRect.maxX - 2
                && abs(checkbox.midY - labelRect.midY) <= 6
        }
        return matches.count == 1 ? matches[0] : nil
    }

    static func accessibleName(title: String?, description: String?, value: String?) -> String? {
        [title, description, value].compactMap { candidate in
            guard let candidate, !candidate.isEmpty else { return nil }
            return candidate
        }.first
    }

    private func performReset() throws {
        let trusted = AXIsProcessTrustedWithOptions([
            kAXTrustedCheckOptionPrompt.takeUnretainedValue(): true
        ] as CFDictionary)
        guard trusted else {
            SystemSettingsOpener.openAccessibility()
            throw UniversalControlResetError.accessibilityPermissionRequired
        }

        SystemSettingsOpener.openDisplays()
        guard let settings = waitForSettingsApplication() else {
            throw UniversalControlResetError.settingsUnavailable
        }
        let application = AXUIElementCreateApplication(settings.processIdentifier)

        let sheet: AXUIElement
        if let existing = findAdvancedSheet(in: application) {
            sheet = existing
        } else {
            guard let advanced = waitForAdvancedButton(in: application) else {
                throw UniversalControlResetError.advancedButtonNotFound(accessibilityDiagnostics(for: application))
            }
            try press(advanced)
            guard let opened = waitForAdvancedSheet(in: application) else {
                throw UniversalControlResetError.advancedSheetNotFound
            }
            sheet = opened
        }

        guard let checkbox = findMasterCheckbox(in: sheet) else {
            throw UniversalControlResetError.masterSwitchNotFound
        }

        do {
            if try isEnabled(checkbox) {
                try pressAndWait(checkbox, expected: false)
                Thread.sleep(forTimeInterval: 1.5)
            }
            try pressAndWait(checkbox, expected: true)
            close(sheet)
        } catch {
            if (try? isEnabled(checkbox)) == false {
                try? pressAndWait(checkbox, expected: true)
            }
            throw error
        }
    }

    private func waitForSettingsApplication() -> NSRunningApplication? {
        for _ in 0..<100 {
            if let application = NSRunningApplication.runningApplications(
                withBundleIdentifier: "com.apple.systempreferences"
            ).first {
                return application
            }
            Thread.sleep(forTimeInterval: 0.1)
        }
        return nil
    }

    private func waitForAdvancedSheet(in application: AXUIElement) -> AXUIElement? {
        for _ in 0..<50 {
            if let sheet = findAdvancedSheet(in: application) { return sheet }
            Thread.sleep(forTimeInterval: 0.1)
        }
        return nil
    }

    private func waitForAdvancedButton(in application: AXUIElement) -> AXUIElement? {
        for _ in 0..<50 {
            if let button = descendants(of: application).first(where: {
                role(of: $0) == kAXButtonRole
                    && ["高级…", "Advanced…"].contains(title(of: $0))
            }) {
                return button
            }
            Thread.sleep(forTimeInterval: 0.1)
        }
        return nil
    }

    private func findAdvancedSheet(in application: AXUIElement) -> AXUIElement? {
        descendants(of: application).first { element in
            role(of: element) == kAXSheetRole
                && descendants(of: element).contains { candidate in
                    role(of: candidate) == kAXStaticTextRole
                        && valueString(of: candidate) == Self.masterLabel
                }
        }
    }

    private func findMasterCheckbox(in sheet: AXUIElement) -> AXUIElement? {
        let elements = descendants(of: sheet)
        let labels = elements.filter {
            role(of: $0) == kAXStaticTextRole && valueString(of: $0) == Self.masterLabel
        }
        guard labels.count == 1, let labelRect = rect(of: labels[0]) else { return nil }

        let checkboxes = elements.filter { role(of: $0) == kAXCheckBoxRole }
        let rects = checkboxes.map(rect(of:))
        guard rects.allSatisfy({ $0 != nil }) else { return nil }
        let unwrapped = rects.compactMap { $0 }
        guard let index = Self.matchingCheckboxIndex(
            labelRect: labelRect,
            checkboxRects: unwrapped
        ) else {
            return nil
        }
        return checkboxes[index]
    }

    private func isEnabled(_ checkbox: AXUIElement) throws -> Bool {
        guard let value = attribute(checkbox, kAXValueAttribute) as? NSNumber else {
            throw UniversalControlResetError.masterSwitchNotFound
        }
        return value.intValue == 1
    }

    private func pressAndWait(_ checkbox: AXUIElement, expected: Bool) throws {
        try press(checkbox)
        for _ in 0..<30 {
            if try isEnabled(checkbox) == expected { return }
            Thread.sleep(forTimeInterval: 0.1)
        }
        throw UniversalControlResetError.stateDidNotChange(expected)
    }

    private func press(_ element: AXUIElement) throws {
        let result = AXUIElementPerformAction(element, kAXPressAction as CFString)
        guard result == .success else {
            throw UniversalControlResetError.actionFailed(result.rawValue)
        }
    }

    private func close(_ sheet: AXUIElement) {
        guard let done = descendants(of: sheet).first(where: {
            role(of: $0) == kAXButtonRole && ["完成", "Done"].contains(title(of: $0))
        }) else { return }
        _ = AXUIElementPerformAction(done, kAXPressAction as CFString)
    }

    private func accessibilityDiagnostics(for application: AXUIElement) -> String {
        let direct = attribute(application, kAXChildrenAttribute) as? [AXUIElement] ?? []
        let windows = attribute(application, kAXWindowsAttribute) as? [AXUIElement] ?? []
        let elements = descendants(of: application)
        let buttons = elements.filter { role(of: $0) == kAXButtonRole }
            .compactMap(title(of:))
        return "子项 \(direct.count)，窗口 \(windows.count)，元素 \(elements.count)，按钮 \(buttons.joined(separator: "、"))"
    }

    private func descendants(of root: AXUIElement, depth: Int = 0) -> [AXUIElement] {
        guard depth <= 40 else { return [] }
        var result = [root]
        for child in children(of: root) {
            result.append(contentsOf: descendants(of: child, depth: depth + 1))
        }
        return result
    }

    private func children(of element: AXUIElement) -> [AXUIElement] {
        let directChildren = attribute(element, kAXChildrenAttribute) as? [AXUIElement] ?? []
        let windows = attribute(element, kAXWindowsAttribute) as? [AXUIElement] ?? []
        return (directChildren + windows).reduce(into: [AXUIElement]()) { result, child in
            if !result.contains(where: { CFEqual($0, child) }) {
                result.append(child)
            }
        }
    }

    private func role(of element: AXUIElement) -> String? {
        attribute(element, kAXRoleAttribute) as? String
    }

    private func title(of element: AXUIElement) -> String? {
        Self.accessibleName(
            title: attribute(element, kAXTitleAttribute) as? String,
            description: attribute(element, kAXDescriptionAttribute) as? String,
            value: attribute(element, kAXValueAttribute) as? String
        )
    }

    private func valueString(of element: AXUIElement) -> String? {
        attribute(element, kAXValueAttribute) as? String
    }

    private func attribute(_ element: AXUIElement, _ name: String) -> CFTypeRef? {
        var value: CFTypeRef?
        guard AXUIElementCopyAttributeValue(element, name as CFString, &value) == .success else {
            return nil
        }
        return value
    }

    private func rect(of element: AXUIElement) -> CGRect? {
        guard let positionValue = attribute(element, kAXPositionAttribute),
              let sizeValue = attribute(element, kAXSizeAttribute),
              CFGetTypeID(positionValue) == AXValueGetTypeID(),
              CFGetTypeID(sizeValue) == AXValueGetTypeID() else {
            return nil
        }
        let positionAXValue = positionValue as! AXValue
        let sizeAXValue = sizeValue as! AXValue
        var position = CGPoint.zero
        var size = CGSize.zero
        guard AXValueGetType(positionAXValue) == .cgPoint,
              AXValueGetType(sizeAXValue) == .cgSize,
              AXValueGetValue(positionAXValue, .cgPoint, &position),
              AXValueGetValue(sizeAXValue, .cgSize, &size) else {
            return nil
        }
        return CGRect(origin: position, size: size)
    }
}
