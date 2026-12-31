import DesignSystem
import SwiftUI

struct AppTabView<AccountsContent: View>: View {
    @State private var selected = AppTab.accounts
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .caption2) private var labelSize = TypeSize.smallDefault

    let accounts: AccountsContent
    let onLeaveAccounts: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            TabView(selection: $selected) {
                Tab(AppTab.accounts.title, image: AppTab.accounts.icon, value: AppTab.accounts) {
                    accounts
                        .toolbarVisibility(.hidden, for: .tabBar)
                }
                ForEach([AppTab.payments, .insights, .messages], id: \.self) { tab in
                    Tab(tab.title, image: tab.icon, value: tab) {
                        UnavailableFeatureView(tab: tab)
                            .toolbarVisibility(.hidden, for: .tabBar)
                    }
                }
            }
            tabBar
        }
        .onChange(of: selected) { oldValue, _ in
            if oldValue == .accounts { onLeaveAccounts() }
        }
    }

    private var tabBar: some View {
        Group {
            if dynamicTypeSize.isAccessibilitySize {
                VStack(spacing: 0) {
                    HStack(spacing: 0) {
                        tabButton(.accounts)
                        tabButton(.payments)
                    }
                    HStack(spacing: 0) {
                        tabButton(.insights)
                        tabButton(.messages)
                    }
                }
            } else {
                HStack(spacing: 0) {
                    ForEach(AppTab.allCases, id: \.self) { tab in tabButton(tab) }
                }
            }
        }
        .background { Color.surfaceDefault.ignoresSafeArea(edges: .bottom) }
    }

    private func tabButton(_ tab: AppTab) -> some View {
        Button {
            selected = tab
        } label: {
            VStack {
                Image(tab.icon)
                    .accessibilityHidden(true)
                Text(tab.title)
                    .font(ThemeTypography.systemFont(size: labelSize, weight: .semibold))
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity, minHeight: 44)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .foregroundStyle(selected == tab ? Color.interactivePrimaryDefault : Color.textSecondary)
        .accessibilityAddTraits(selected == tab ? [.isSelected] : [])
        .accessibilityIdentifier("shell.tab.\(tab.rawValue)")
    }
}
