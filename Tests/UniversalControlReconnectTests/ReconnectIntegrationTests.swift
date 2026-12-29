import XCTest
@testable import UniversalControlReconnect

@MainActor
final class ReconnectIntegrationTests: XCTestCase {
    func testRealUniversalControlReset() async throws {
        guard ProcessInfo.processInfo.environment["RUN_UNIVERSAL_CONTROL_INTEGRATION"] == "1" else {
            throw XCTSkip("Set RUN_UNIVERSAL_CONTROL_INTEGRATION=1 to run the real reset test")
        }

        let startDate = Date()
        let resetter = AccessibilityMasterSwitchResetter()
        try await resetter.resetMasterSwitch()

        let checker = LogUniversalControlConnectionChecker()
        var connected = false
        for _ in 0..<60 {
            if try await checker.hasConnected(since: startDate) {
                connected = true
                break
            }
            try await Task.sleep(nanoseconds: 1_000_000_000)
        }
        XCTAssertTrue(connected, "No new TargetConnect session was found within 60 seconds")
    }
}
