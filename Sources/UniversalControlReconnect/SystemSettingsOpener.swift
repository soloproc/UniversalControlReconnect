import AppKit

enum SystemSettingsOpener {
    static func openDisplays() {
        open("x-apple.systempreferences:com.apple.Displays-Settings.extension")
    }

    static func openAccessibility() {
        open("x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility")
    }

    private static func open(_ string: String) {
        guard let url = URL(string: string) else { return }
        NSWorkspace.shared.open(url)
    }
}
