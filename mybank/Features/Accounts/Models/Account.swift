struct Account: Identifiable {
    let id: String
    let name: String
    let identifier: AccountIdentifier
    let availableBalance: AUDAmount
}
