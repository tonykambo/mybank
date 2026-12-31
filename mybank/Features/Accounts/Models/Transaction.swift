import Foundation

struct Transaction: Identifiable {
    let id: String
    let merchant: String
    let date: Date
    let amount: AUDAmount
    let category: TransactionCategory?
}
