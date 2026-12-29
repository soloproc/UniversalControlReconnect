import Foundation

public enum UniversalControlConnectionError: LocalizedError {
    case logCommandFailed(String)

    public var errorDescription: String? {
        switch self {
        case .logCommandFailed(let message):
            return "无法验证穿屏会话：\(message)"
        }
    }
}

public final class LogUniversalControlConnectionChecker: UniversalControlConnectionChecking, @unchecked Sendable {
    public init() {}

    public func hasConnected(since startDate: Date) async throws -> Bool {
        try await Task.detached(priority: .utility) {
            try Self.query(since: startDate)
        }.value
    }

    static func containsConnectedSession(_ output: String) -> Bool {
        let connectedDevicesPattern = #"Connected Devices IDS: \[[ \t]*[0-9A-Fa-f]+(?:[ \t]*,[ \t]*[0-9A-Fa-f]+)*[ \t]*\]"#
        return output.contains("TargetConnect")
            && output.range(of: connectedDevicesPattern, options: .regularExpression) != nil
    }

    private static func query(since startDate: Date) throws -> Bool {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = .current
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"

        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/usr/bin/log")
        process.arguments = [
            "show",
            "--start", formatter.string(from: startDate.addingTimeInterval(-1)),
            "--style", "compact",
            "--predicate", "process == \"UniversalControl\" && (eventMessage CONTAINS \"TargetConnect\" || eventMessage CONTAINS \"Connected Devices IDS\")"
        ]

        let pipe = Pipe()
        process.standardOutput = pipe
        process.standardError = pipe
        try process.run()
        process.waitUntilExit()
        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        let output = String(data: data, encoding: .utf8) ?? ""

        guard process.terminationStatus == 0 else {
            throw UniversalControlConnectionError.logCommandFailed(output.trimmingCharacters(in: .whitespacesAndNewlines))
        }
        return containsConnectedSession(output)
    }
}
