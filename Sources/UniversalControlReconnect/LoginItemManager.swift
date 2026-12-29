import ServiceManagement

protocol LoginItemServicing {
    var isEnabled: Bool { get }
    func register() throws
}

struct MainAppLoginItemService: LoginItemServicing {
    var isEnabled: Bool {
        SMAppService.mainApp.status == .enabled
    }

    func register() throws {
        try SMAppService.mainApp.register()
    }
}

func enableLoginItem(service: LoginItemServicing) throws {
    guard !service.isEnabled else { return }
    try service.register()
}
