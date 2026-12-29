import XCTest
@testable import UniversalControlReconnect

final class UniversalControlAccessibilityTests: XCTestCase {
    func testCheckboxMatchingUsesLabelRowAndRightSide() {
        let label = CGRect(x: 163, y: 414, width: 265, height: 18)
        let checkboxes = [
            CGRect(x: 537, y: 415, width: 36, height: 16),
            CGRect(x: 537, y: 471, width: 36, height: 16),
            CGRect(x: 537, y: 527, width: 36, height: 16)
        ]

        XCTAssertEqual(
            AccessibilityMasterSwitchResetter.matchingCheckboxIndex(
                labelRect: label,
                checkboxRects: checkboxes
            ),
            0
        )
    }

    func testCheckboxMatchingRejectsAmbiguousRows() {
        let label = CGRect(x: 100, y: 100, width: 200, height: 20)
        let checkboxes = [
            CGRect(x: 400, y: 100, width: 30, height: 20),
            CGRect(x: 500, y: 100, width: 30, height: 20)
        ]

        XCTAssertNil(
            AccessibilityMasterSwitchResetter.matchingCheckboxIndex(
                labelRect: label,
                checkboxRects: checkboxes
            )
        )
    }

    func testAccessibleNameFallsBackToDescriptionAndValue() {
        XCTAssertEqual(
            AccessibilityMasterSwitchResetter.accessibleName(
                title: nil,
                description: "高级…",
                value: nil
            ),
            "高级…"
        )
        XCTAssertEqual(
            AccessibilityMasterSwitchResetter.accessibleName(
                title: "",
                description: nil,
                value: "完成"
            ),
            "完成"
        )
        XCTAssertEqual(
            AccessibilityMasterSwitchResetter.accessibleName(
                title: "高级…",
                description: "其他名称",
                value: nil
            ),
            "高级…"
        )
    }
}

final class UniversalControlConnectionLogTests: XCTestCase {
    func testOnlyCompleteTargetSessionCountsAsConnected() {
        let readyOnly = "P2P 1234ABCD/9E5D: Connection Ready"
        XCTAssertFalse(LogUniversalControlConnectionChecker.containsConnectedSession(readyOnly))

        let targetOnly = "P2P 1234ABCD/9E5D/EVNT: TargetConnect"
        XCTAssertFalse(LogUniversalControlConnectionChecker.containsConnectedSession(targetOnly))

        let complete = """
        P2P 1234ABCD/9E5D/EVNT: TargetConnect
        Connected Devices IDS: [1234ABCD]
        """
        XCTAssertTrue(LogUniversalControlConnectionChecker.containsConnectedSession(complete))
    }

    func testAnyDeviceWithCompleteSessionCountsAsConnected() {
        let output = """
        P2P ABCDEF12/9E5D/EVNT: TargetConnect
        Connected Devices IDS: [ABCDEF12]
        """
        XCTAssertTrue(LogUniversalControlConnectionChecker.containsConnectedSession(output))
    }

    func testEmptyDeviceListDoesNotCountAsConnected() {
        let output = """
        P2P 1234ABCD/9E5D/EVNT: TargetConnect
        Connected Devices IDS: []
        """
        XCTAssertFalse(LogUniversalControlConnectionChecker.containsConnectedSession(output))
    }

    func testMultipleConnectedDevicesCountAsConnected() {
        let output = """
        P2P ABCDEF12/9E5D/EVNT: TargetConnect
        Connected Devices IDS: [ABCDEF12, 12345678]
        """
        XCTAssertTrue(LogUniversalControlConnectionChecker.containsConnectedSession(output))
    }
}
