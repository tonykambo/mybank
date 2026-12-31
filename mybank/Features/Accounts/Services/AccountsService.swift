protocol AccountsService {
    func accounts() -> [Account]
    func transactions(for accountID: String) -> [Transaction]
}
