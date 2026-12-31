enum TransactionCategory {
    case grocery, salary, entertainment, interest

    var details: (name: String, icon: String) {
        switch self {
        case .grocery: ("Grocery", "TransactionGrocery")
        case .salary: ("Salary", "TransactionIncome")
        case .entertainment: ("Entertainment", "TransactionEntertainment")
        case .interest: ("Interest", "TransactionInterest")
        }
    }
}
