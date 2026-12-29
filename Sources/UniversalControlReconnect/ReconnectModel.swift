import Foundation
import Combine

public enum ReconnectPhase: Equatable {
    case idle
    case resetting
    case waitingToReconnect
    case finished
    case resetPending
    case failed(String)
}

public protocol UniversalControlResetting {
    func resetMasterSwitch() async throws
}

public protocol UniversalControlConnectionChecking {
    func hasConnected(since startDate: Date) async throws -> Bool
}

public protocol SleepProviding {
    func sleep(seconds: UInt64) async throws
}

public struct TaskSleepProvider: SleepProviding {
    public init() {}

    public func sleep(seconds: UInt64) async throws {
        try await Task.sleep(nanoseconds: seconds * 1_000_000_000)
    }
}

@MainActor
public final class ReconnectModel: ObservableObject {
    @Published public private(set) var phase: ReconnectPhase = .idle
    @Published public private(set) var isRunning = false

    private let universalControl: any UniversalControlResetting
    private let connectionChecker: any UniversalControlConnectionChecking
    private let sleeper: SleepProviding
    private let reconnectWait: UInt64

    public init(
        universalControl: any UniversalControlResetting,
        connectionChecker: any UniversalControlConnectionChecking,
        sleeper: SleepProviding,
        reconnectWait: UInt64 = 60
    ) {
        self.universalControl = universalControl
        self.connectionChecker = connectionChecker
        self.sleeper = sleeper
        self.reconnectWait = reconnectWait
    }

    public var statusText: String {
        switch phase {
        case .idle: return "通用控制重连就绪"
        case .resetting: return "正在重置通用控制…"
        case .waitingToReconnect: return "正在验证穿屏会话…"
        case .finished: return "已建立穿屏会话"
        case .resetPending: return "已重置，请推向屏幕边缘完成连接"
        case .failed(let message): return "重连失败：\(message)"
        }
    }

    public func reconnect() async {
        guard !isRunning else { return }
        isRunning = true
        defer { isRunning = false }

        let startDate = Date()
        do {
            phase = .resetting
            try await universalControl.resetMasterSwitch()

            phase = .waitingToReconnect
            let checkCount = max(1, Int(min(reconnectWait, UInt64(Int.max))))
            for attempt in 0..<checkCount {
                if try await connectionChecker.hasConnected(since: startDate) {
                    phase = .finished
                    NSLog("Universal Control reconnect verified")
                    return
                }
                if attempt < checkCount - 1 {
                    try await sleeper.sleep(seconds: 1)
                }
            }
            phase = .resetPending
            NSLog("Universal Control reset completed without a new session")
        } catch {
            NSLog("Universal Control reconnect failed: %@", error.localizedDescription)
            phase = .failed(error.localizedDescription)
        }
    }
}
