enum AppTab: String, CaseIterable {
    case accounts, payments, insights, messages

    var title: String {
        switch self {
        case .accounts: "Accounts"
        case .payments: "Payments"
        case .insights: "Insights"
        case .messages: "Messages"
        }
    }

    var icon: String {
        switch self {
        case .accounts: "Wallet"
        case .payments: "CreditCard"
        case .insights: "Lightbulb"
        case .messages: "MessageCircle"
        }
    }
}
