import Testing
@testable import mybank

@MainActor
struct AccountsListViewModelTests {
    @Test func preservesServiceOrderAndComputesSignedAggregate() {
        let viewModel = AccountsViewModel(service: StubAccountsService(summaries: [
            Account(id: "z", name: "Savings", identifier: .bank(bsb: "000-001", number: "00000002"),
                    availableBalance: AUDAmount(minorUnits: 1_293_055)),
            Account(id: "a", name: "Card", identifier: .card(firstSix: "000000", lastFour: "0003"),
                    availableBalance: AUDAmount(minorUnits: -124_010)),
            Account(id: "n", name: "Everyday", identifier: .bank(bsb: "000-001", number: "00000001"),
                    availableBalance: AUDAmount(minorUnits: 425_030))
        ]))

        #expect(viewModel.accounts.map(\.id) == ["z", "a", "n"])
        #expect(viewModel.accounts.map(\.availableBalance.display) == ["+$12,930.55", "−$1,240.10", "+$4,250.30"])
        #expect(viewModel.combinedBalance.display == "+$15,940.75")
    }

    @Test func zeroHasNoSignAndIdentifiersPreserveOnlyAllowedDigits() {
        let bank = AccountIdentifier.bank(bsb: "000-001", number: "00000002")
        let card = AccountIdentifier.card(firstSix: "000000", lastFour: "0003")

        #expect(AUDAmount(minorUnits: 0).display == "$0.00")
        #expect(bank.display == "000-001 · 00000002")
        #expect(bank.announcement == "BSB 000-001, account number 00000002")
        #expect(card.display == "0000 00•• •••• 0003")
        #expect(card.announcement == "Card 0 0 0 0 0 0, six digits hidden, ending 0 0 0 3")
    }
}
