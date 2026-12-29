import XCTest
@testable import UniversalControlReconnect

private final class ResetFake: UniversalControlResetting {
    var resetCount = 0

    func resetMasterSwitch() async throws {
        resetCount += 1
    }
}

private struct ConnectedFake: UniversalControlConnectionChecking {
    func hasConnected(since startDate: Date) async throws -> Bool {
        true
    }
}

private struct NoSleepFake: SleepProviding {
    func sleep(seconds: UInt64) async throws {}
}

@MainActor
final class UniversalControlResetModelTests: XCTestCase {
    func testNewSessionAfterMasterSwitchResetReportsConnected() async {
        let reset = ResetFake()
        let model = ReconnectModel(
            universalControl: reset,
            connectionChecker: ConnectedFake(),
            sleeper: NoSleepFake(),
            reconnectWait: 0
        )

        await model.reconnect()

        XCTAssertEqual(reset.resetCount, 1)
        XCTAssertEqual(model.phase, .finished)
        XCTAssertEqual(model.statusText, "已建立穿屏会话")
    }
}
