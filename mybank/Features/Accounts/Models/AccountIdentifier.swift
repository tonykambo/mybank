enum AccountIdentifier {
    case bank(bsb: String, number: String)
    case card(firstSix: String, lastFour: String)

    var display: String {
        switch self {
        case let .bank(bsb, number): "\(bsb) · \(number)"
        case let .card(firstSix, lastFour): "\(firstSix.prefix(4)) \(firstSix.suffix(2))•• •••• \(lastFour)"
        }
    }

    var announcement: String {
        switch self {
        case let .bank(bsb, number): "BSB \(bsb), account number \(number)"
        case let .card(firstSix, lastFour):
            "Card \(firstSix.map(String.init).joined(separator: " ")), six digits hidden, ending \(lastFour.map(String.init).joined(separator: " "))"
        }
    }
}
