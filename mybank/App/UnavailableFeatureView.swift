import DesignSystem
import SwiftUI

struct UnavailableFeatureView: View {
    let tab: AppTab
    @ScaledMetric(relativeTo: .headline) private var titleSize = TypeSize.headingH3
    @ScaledMetric(relativeTo: .body) private var bodySize = TypeSize.bodyLarge

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Spacing.points12) {
                Text(tab.title)
                    .font(ThemeTypography.systemFont(size: titleSize, weight: .semibold))
                    .foregroundStyle(Color.textPrimary)
                    .accessibilityAddTraits(.isHeader)
                Text("Not yet available")
                    .font(ThemeTypography.systemFont(size: bodySize))
                    .foregroundStyle(Color.textSecondary)
                    .accessibilityIdentifier("shell.placeholder.\(tab.rawValue)")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Spacing.points24)
        }
        .background(Color.backgroundBase.ignoresSafeArea())
    }
}
