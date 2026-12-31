import Foundation

enum TransactionFixtures {
    static let history: [String: [Transaction]] = [
        "everydayAccount": [
            transaction("e1", "Woolworths", day: 18, minorUnits: -5_420, category: .grocery),
            transaction("e2", "Salary", day: 18, minorUnits: 320_000, category: .salary),
            transaction("e3", "Netflix", day: 16, minorUnits: -1_599, category: .entertainment)
        ],
        "netsaverSavings": [
            transaction("s1", "Savings interest", day: 17, minorUnits: 2_475, category: .interest)
        ]
    ]

    private static func transaction(
        _ id: String, _ merchant: String, day: Int, minorUnits: Int, category: TransactionCategory
    ) -> Transaction {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = .gmt
        let components = DateComponents(year: 2026, month: 8, day: day, hour: 12)
        guard let date = calendar.date(from: components) else {
            preconditionFailure("Invalid demo transaction date")
        }
        return Transaction(id: id, merchant: merchant, date: date,
                           amount: AUDAmount(minorUnits: minorUnits), category: category)
    }
}
