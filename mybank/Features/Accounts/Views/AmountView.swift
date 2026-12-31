import DesignSystem
import SwiftUI

struct AmountView: View {
    let amount: AUDAmount
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .body) private var size = TypeSize.bodyLarge

    var body: some View {
        let display = amount.display
        let usesArtwork = amount.minorUnits != 0 && !dynamicTypeSize.isAccessibilitySize
        HStack(spacing: 0) {
            if usesArtwork {
                Image(amount.minorUnits < 0 ? "AmountMinus" : "AmountPlus")
                    .foregroundStyle(amount.minorUnits < 0 ? Color.iconsError : Color.iconsSuccess)
                    .accessibilityHidden(true)
            }
            Text(usesArtwork ? String(display.dropFirst()) : display)
                .foregroundStyle(Color.textPrimary)
        }
        .font(ThemeTypography.systemFont(size: size, weight: .semibold))
        .fixedSize(horizontal: false, vertical: true)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(amount.announcement)
    }
}
