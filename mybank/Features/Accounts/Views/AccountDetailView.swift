import DesignSystem
import SwiftUI

struct AccountDetailView: View {
    let detail: AccountDetail
    let onClose: () -> Void
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .headline) private var headingSize = TypeSize.headingH3
    @ScaledMetric(relativeTo: .caption) private var captionSize = TypeSize.captionDefault

    var body: some View {
        ScrollView {
            VStack(spacing: Spacing.points24) {
                VStack(spacing: Spacing.points12) {
                    Text(detail.account.name)
                        .foregroundStyle(Color.textPrimary)
                        .accessibilityAddTraits(.isHeader)
                        .accessibilityIdentifier("accounts.detail.title")
                    Text(detail.account.availableBalance.display)
                        .foregroundStyle(Color.textPrimary)
                        .accessibilityLabel("Available balance")
                        .accessibilityValue(detail.account.availableBalance.announcement)
                        .accessibilityIdentifier("accounts.detail.availableBalance")
                }
                .font(ThemeTypography.systemFont(size: headingSize, weight: .semibold))
                .multilineTextAlignment(.center)

                VStack(spacing: Spacing.points12) {
                    let layout = dynamicTypeSize.isAccessibilitySize
                        ? AnyLayout(VStackLayout(spacing: Spacing.points12))
                        : AnyLayout(HStackLayout(alignment: .top, spacing: Spacing.points12))
                    layout {
                        unavailableAction("Pay", id: "pay", icon: "DetailPay")
                        unavailableAction("Transfer", id: "transfer", icon: "DetailTransfer")
                        unavailableAction("Details", id: "details", icon: "DetailInfo")
                    }
                    Text("Actions not yet available")
                        .accessibilityHidden(true)
                }
                .font(ThemeTypography.systemFont(size: captionSize, weight: .semibold))
                .foregroundStyle(Color.textSecondary)

                VStack(alignment: .leading, spacing: Spacing.points24) {
                    if detail.groups.isEmpty {
                        Text("No recent transactions")
                            .foregroundStyle(Color.textSecondary)
                    } else {
                        ForEach(detail.groups) { group in
                            TransactionGroupView(group: group)
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(Spacing.points24)
        }
        .safeAreaInset(edge: .top, spacing: 0) {
            Button(action: onClose) {
                Image(systemName: "xmark")
                    .foregroundStyle(Color.textSecondary)
                    .frame(minWidth: 44, minHeight: 44)
                    .background(Color.surfaceDefault, in: .circle)
                    .contentShape(.circle)
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Close")
            .accessibilityIdentifier("accounts.detail.close")
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal, Spacing.points12)
            .padding(.top, Spacing.points12)
            .background(Color.backgroundBase)
        }
        .background(Color.backgroundBase.ignoresSafeArea())
    }

    private func unavailableAction(_ title: String, id: String, icon: String) -> some View {
        Button(action: {}) {
            VStack {
                Image(icon)
                    .frame(minWidth: 44, minHeight: 44)
                    .background(Color.surfaceDefault, in: .rect(cornerRadius: Radius.points12))
                    .accessibilityHidden(true)
                Text(title)
            }
        }
        .buttonStyle(.plain)
        .disabled(true)
        .accessibilityLabel(title)
        .accessibilityValue("Not yet available")
        .accessibilityIdentifier("accounts.detail.action.\(id)")
    }
}
