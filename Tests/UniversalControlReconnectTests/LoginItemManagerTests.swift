import XCTest
@testable import UniversalControlReconnect

private final class FakeLoginItemService: LoginItemServicing {
    var isEnabled: Bool
    var registerCalls = 0

    init(isEnabled: Bool) {
        self.isEnabled = isEnabled
    }

    func register() throws {
        registerCalls += 1
    }
}

final class LoginItemManagerTests: XCTestCase {
    func testEnableRegistersWhenDisabled() throws {
        let service = FakeLoginItemService(isEnabled: false)

        try enableLoginItem(service: service)

        XCTAssertEqual(service.registerCalls, 1)
    }

    func testEnableDoesNothingWhenAlreadyEnabled() throws {
        let service = FakeLoginItemService(isEnabled: true)

        try enableLoginItem(service: service)

        XCTAssertEqual(service.registerCalls, 0)
    }
}
