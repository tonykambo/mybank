import DesignSystem
import SwiftUI

struct AccountRowView: View {
    let account: Account
    let onSelect: () -> Void
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .body) private var titleSize = TypeSize.bodyLarge
    @ScaledMetric(relativeTo: .caption) private var identifierSize = TypeSize.captionDefault

    var body: some View {
        Button(action: onSelect) {
            let layout = dynamicTypeSize.isAccessibilitySize
                ? AnyLayout(VStackLayout(alignment: .leading, spacing: Spacing.points12))
                : AnyLayout(HStackLayout(spacing: Spacing.points12))
            layout {
                VStack(alignment: .leading) {
                    Text(account.name)
                        .font(ThemeTypography.systemFont(size: titleSize, weight: .semibold))
                        .foregroundStyle(Color.textPrimary)
                    Text(account.identifier.display)
                        .font(ThemeTypography.systemFont(size: identifierSize))
                        .foregroundStyle(Color.textSecondary)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                AmountView(amount: account.availableBalance)
                    .frame(maxWidth: dynamicTypeSize.isAccessibilitySize ? .infinity : nil, alignment: .trailing)
            }
            .padding(Spacing.points12)
            .frame(minHeight: 44)
            .background(Color.surfaceDefault, in: .rect(cornerRadius: Radius.points12))
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(account.name)
        .accessibilityValue("\(account.identifier.announcement), \(account.availableBalance.announcement)")
        .accessibilityIdentifier("accounts.row.\(account.id)")
    }
}
