import Foundation
import Observation

@MainActor
@Observable
final class AccountsViewModel {
    private let service: any AccountsService
    let accounts: [Account]

    init(service: any AccountsService) {
        self.service = service
        accounts = service.accounts()
    }

    var combinedBalance: AUDAmount {
        AUDAmount(minorUnits: accounts.reduce(0) { $0 + $1.availableBalance.minorUnits })
    }

    func detail(for accountID: String) -> AccountDetail? {
        guard let account = accounts.first(where: { $0.id == accountID }) else { return nil }
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: "Australia/Sydney") ?? .gmt
        let style = Date.FormatStyle(
            date: .complete, time: .omitted, locale: Locale(identifier: "en_AU"),
            calendar: calendar, timeZone: calendar.timeZone
        )
        let transactionsByDay = Dictionary(grouping: service.transactions(for: accountID)) {
            calendar.startOfDay(for: $0.date)
        }
        let groups = transactionsByDay.sorted { $0.key > $1.key }.map { day, transactions in
            TransactionGroup(id: day, title: day.formatted(style), transactions: transactions)
        }
        return AccountDetail(account: account, groups: groups)
    }
}
