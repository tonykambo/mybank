import Foundation

struct TransactionGroup: Identifiable {
    let id: Date
    let title: String
    let transactions: [Transaction]
}
