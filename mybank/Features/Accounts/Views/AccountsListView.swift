import DesignSystem
import SwiftUI

struct AccountsListView: View {
    let viewModel: AccountsViewModel
    @Bindable var router: AccountsRouter
    @ScaledMetric(relativeTo: .headline) private var headingSize = TypeSize.headingH3

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.points12) {
                VStack(alignment: .leading, spacing: Spacing.points12) {
                    Text("Good morning, Alex")
                        .foregroundStyle(Color.textBrand)
                        .accessibilityAddTraits(.isHeader)
                    Text(viewModel.combinedBalance.display)
                        .foregroundStyle(Color.textPrimary)
                        .accessibilityLabel("Combined available balance, \(viewModel.combinedBalance.announcement)")
                }
                .font(ThemeTypography.systemFont(size: headingSize, weight: .semibold))
                .padding(.bottom, Spacing.points12)

                ForEach(viewModel.accounts) { account in
                    AccountRowView(account: account) { router.show(account) }
                }
            }
            .padding(.horizontal, Spacing.points24)
            .padding(.vertical, Spacing.points12)
        }
        .background(Color.backgroundBase.ignoresSafeArea())
        .sheet(item: $router.route) { route in
            if let detail = viewModel.detail(for: route.id) {
                AccountDetailView(detail: detail, onClose: router.close)
                    .presentationDragIndicator(.visible)
            }
        }
    }
}
