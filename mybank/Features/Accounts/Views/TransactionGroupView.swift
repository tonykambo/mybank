import DesignSystem
import SwiftUI

struct TransactionGroupView: View {
    let group: TransactionGroup
    @ScaledMetric(relativeTo: .body) private var headingSize = TypeSize.bodyDefault

    var body: some View {
        VStack(alignment: .leading, spacing: Spacing.points12) {
            Text(group.title)
                .font(ThemeTypography.systemFont(size: headingSize, weight: .semibold))
                .foregroundStyle(Color.textSecondary)
                .accessibilityAddTraits(.isHeader)
            VStack(spacing: 0) {
                ForEach(group.transactions) { transaction in
                    TransactionRowView(transaction: transaction, dateLabel: group.title)
                }
            }
            .background(Color.surfaceDefault, in: .rect(cornerRadius: Radius.points12))
        }
    }
}
