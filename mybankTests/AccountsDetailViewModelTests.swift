import Foundation
import Testing
@testable import mybank

@MainActor
struct AccountsDetailViewModelTests {
    @Test func groupsSelectedHistoryByAustralianDateAndPreservesSameDayOrder() throws {
        let viewModel = AccountsViewModel(service: StubAccountsService(
            summaries: [account("everyday"), account("other")],
            history: [
                "everyday": [
                    transaction("older", at: 0, minorUnits: -1_599),
                    transaction("debit", at: 57_600, minorUnits: -5_420),
                    transaction("credit", at: 64_800, minorUnits: 320_000)
                ],
                "other": [transaction("otherCredit", at: 0, minorUnits: 100)]
            ]
        ))

        let detail = try #require(viewModel.detail(for: "everyday"))
        #expect(detail.account.id == "everyday")
        #expect(detail.groups.map(\.title) == ["Friday 2 January 1970", "Thursday 1 January 1970"])
        #expect(detail.groups.map { $0.transactions.map(\.id) } == [["debit", "credit"], ["older"]])
        #expect(detail.groups.flatMap(\.transactions).map(\.amount.display) == ["−$54.20", "+$3,200.00", "−$15.99"])
        #expect(viewModel.detail(for: "other")?.groups.flatMap(\.transactions).map(\.id) == ["otherCredit"])
    }

    @Test func emptyKnownAccountDoesNotFallBackAndUnknownRouteIsIgnored() throws {
        let viewModel = AccountsViewModel(service: StubAccountsService(
            summaries: [account("empty")],
            history: ["stale": [transaction("notVisible", at: 0, minorUnits: 100)]]
        ))
        let detail = try #require(viewModel.detail(for: "empty"))
        #expect(detail.groups.isEmpty)
        #expect(viewModel.detail(for: "stale") == nil)
    }

    private func account(_ id: String) -> Account {
        Account(id: id, name: id, identifier: .bank(bsb: "000-000", number: "00000001"),
                availableBalance: AUDAmount(minorUnits: 0))
    }

    private func transaction(_ id: String, at interval: TimeInterval, minorUnits: Int) -> Transaction {
        Transaction(id: id, merchant: id, date: Date(timeIntervalSince1970: interval),
                    amount: AUDAmount(minorUnits: minorUnits), category: nil)
    }
}
