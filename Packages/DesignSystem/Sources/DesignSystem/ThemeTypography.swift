import SwiftUI

public enum ThemeTypography {
    public static func systemFont(size: CGFloat, weight: Font.Weight = .regular) -> Font {
        .system(size: size, weight: weight)
    }
}
