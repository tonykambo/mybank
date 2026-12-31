import DesignSystem
import SwiftUI

struct TransactionRowView: View {
    let transaction: Transaction
    let dateLabel: String
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .body) private var bodySize = TypeSize.bodyLarge
    @ScaledMetric(relativeTo: .caption) private var captionSize = TypeSize.captionDefault

    var body: some View {
        let layout = dynamicTypeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: Spacing.points12))
            : AnyLayout(HStackLayout(spacing: Spacing.points12))
        layout {
            HStack(spacing: Spacing.points12) {
                if let category = transaction.category?.details {
                    Image(category.icon)
                        .foregroundStyle(Color.iconsBrand)
                        .padding(Spacing.points12)
                        .background(Color.backgroundBrand, in: .rect(cornerRadius: Radius.points12))
                        .accessibilityHidden(true)
                }
                VStack(alignment: .leading) {
                    Text(transaction.merchant)
                        .font(ThemeTypography.systemFont(size: bodySize, weight: .semibold))
                        .foregroundStyle(Color.textPrimary)
                    if let category = transaction.category?.details, category.name != transaction.merchant {
                        Text(category.name)
                            .font(ThemeTypography.systemFont(size: captionSize))
                            .foregroundStyle(Color.textSecondary)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            AmountView(amount: transaction.amount)
                .frame(maxWidth: dynamicTypeSize.isAccessibilitySize ? .infinity : nil, alignment: .trailing)
        }
        .padding(Spacing.points12)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(transaction.merchant), \(dateLabel), \(transaction.amount.announcement)")
        .accessibilityIdentifier("accounts.transaction.\(transaction.id)")
    }
}
