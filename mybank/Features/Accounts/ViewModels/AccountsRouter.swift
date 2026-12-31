import Observation

@MainActor
@Observable
final class AccountsRouter {
    var route: AccountsRoute?

    func show(_ account: Account) {
        route = AccountsRoute(id: account.id)
    }

    func close() {
        route = nil
    }
}
