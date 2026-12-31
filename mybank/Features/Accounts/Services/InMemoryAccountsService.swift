struct InMemoryAccountsService: AccountsService {
    private let history: [String: [Transaction]]

    init(history: [String: [Transaction]] = [:]) {
        self.history = history
    }

    func accounts() -> [Account] {
        [
            Account(id: "everydayAccount", name: "Everyday Account",
                    identifier: .bank(bsb: "000-000", number: "00000001"),
                    availableBalance: AUDAmount(minorUnits: 425_030)),
            Account(id: "netsaverSavings", name: "Netsaver Savings",
                    identifier: .bank(bsb: "000-000", number: "00000002"),
                    availableBalance: AUDAmount(minorUnits: 1_293_055)),
            Account(id: "creditCard", name: "Credit Card",
                    identifier: .card(firstSix: "000000", lastFour: "0003"),
                    availableBalance: AUDAmount(minorUnits: -124_010))
        ]
    }

    func transactions(for accountID: String) -> [Transaction] { history[accountID] ?? [] }
}
