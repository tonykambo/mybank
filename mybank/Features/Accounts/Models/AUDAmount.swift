import Foundation

struct AUDAmount {
    let minorUnits: Int

    var display: String {
        let magnitude = Decimal(Int64(minorUnits)) / 100
        let formatted = abs(magnitude).formatted(
            .currency(code: "AUD").locale(Locale(identifier: "en_AU"))
                .precision(.fractionLength(2))
        )
        return switch minorUnits {
        case ..<0: "−\(formatted)"
        case 0: formatted
        default: "+\(formatted)"
        }
    }

    var announcement: String {
        switch minorUnits {
        case ..<0: "Debit, minus \(display.dropFirst())"
        case 0: display
        default: "Credit, plus \(display.dropFirst())"
        }
    }
}
