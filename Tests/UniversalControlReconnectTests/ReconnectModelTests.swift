import XCTest
@testable import UniversalControlReconnect

private enum TestError: Error { case expected }

private final class FakeReset: UniversalControlResetting {
    var resetCount = 0
    var failure: Error?

    func resetMasterSwitch() async throws {
        if let failure { throw failure }
        resetCount += 1
    }
}

private final class FakeConnectionChecker: UniversalControlConnectionChecking {
    var results: [Result<Bool, Error>] = [.success(false)]
    var checkCount = 0

    func hasConnected(since startDate: Date) async throws -> Bool {
        defer { checkCount += 1 }
        let index = min(checkCount, results.count - 1)
        return try results[index].get()
    }
}

private final class RecordingSleeper: SleepProviding {
    var seconds: [UInt64] = []
    var delayNanoseconds: UInt64 = 0

    func sleep(seconds: UInt64) async throws {
        self.seconds.append(seconds)
        if delayNanoseconds > 0 {
            try await Task.sleep(nanoseconds: delayNanoseconds)
        }
    }
}

@MainActor
final class ReconnectModelTests: XCTestCase {
    private func makeModel(
        reset: FakeReset = FakeReset(),
        checker: FakeConnectionChecker = FakeConnectionChecker(),
        sleeper: RecordingSleeper = RecordingSleeper(),
        reconnectWait: UInt64 = 3
    ) -> ReconnectModel {
        ReconnectModel(
            universalControl: reset,
            connectionChecker: checker,
            sleeper: sleeper,
            reconnectWait: reconnectWait
        )
    }

    func testResetWithoutNewSessionDoesNotReportConnected() async {
        let reset = FakeReset()
        let checker = FakeConnectionChecker()
        let sleeper = RecordingSleeper()
        let model = makeModel(reset: reset, checker: checker, sleeper: sleeper)

        await model.reconnect()

        XCTAssertEqual(reset.resetCount, 1)
        XCTAssertEqual(checker.checkCount, 3)
        XCTAssertEqual(sleeper.seconds, [1, 1])
        XCTAssertEqual(model.phase, .resetPending)
        XCTAssertEqual(model.statusText, "已重置，请推向屏幕边缘完成连接")
    }

    func testDelayedNewSessionReportsConnected() async {
        let checker = FakeConnectionChecker()
        checker.results = [.success(false), .success(true)]
        let sleeper = RecordingSleeper()
        let model = makeModel(checker: checker, sleeper: sleeper)

        await model.reconnect()

        XCTAssertEqual(checker.checkCount, 2)
        XCTAssertEqual(sleeper.seconds, [1])
        XCTAssertEqual(model.phase, .finished)
        XCTAssertEqual(model.statusText, "已建立穿屏会话")
    }

    func testSecondRunCannotOverlap() async {
        let reset = FakeReset()
        let checker = FakeConnectionChecker()
        let sleeper = RecordingSleeper()
        sleeper.delayNanoseconds = 30_000_000
        let model = makeModel(reset: reset, checker: checker, sleeper: sleeper, reconnectWait: 2)

        async let first: Void = model.reconnect()
        try? await Task.sleep(nanoseconds: 5_000_000)
        async let second: Void = model.reconnect()
        await first
        await second

        XCTAssertEqual(reset.resetCount, 1)
        XCTAssertEqual(checker.checkCount, 2)
    }

    func testResetFailureDoesNotReportSuccess() async {
        let reset = FakeReset()
        reset.failure = TestError.expected
        let checker = FakeConnectionChecker()
        let model = makeModel(reset: reset, checker: checker)

        await model.reconnect()

        XCTAssertEqual(reset.resetCount, 0)
        XCTAssertEqual(checker.checkCount, 0)
        guard case .failed = model.phase else {
            return XCTFail("Expected failed phase")
        }
    }

    func testVerificationFailureDoesNotReportSuccess() async {
        let checker = FakeConnectionChecker()
        checker.results = [.failure(TestError.expected)]
        let model = makeModel(checker: checker)

        await model.reconnect()

        guard case .failed = model.phase else {
            return XCTFail("Expected failed phase")
        }
    }
}
