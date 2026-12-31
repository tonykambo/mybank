@testable import mybank

struct StubAccountsService: AccountsService {
    var summaries: [Account]
    var history: [String: [Transaction]] = [:]

    func accounts() -> [Account] { summaries }
    func transactions(for accountID: String) -> [Transaction] { history[accountID] ?? [] }
}
