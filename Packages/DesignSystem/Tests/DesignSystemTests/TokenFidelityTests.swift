import DesignSystem
import SwiftUI
import XCTest

final class TokenFidelityTests: XCTestCase {
    private struct Export: Decodable {
        let appearance: String
        let colors: [String: String]
        let points: [String: Double]
    }

    func testThemeMatchesExportedContract() throws {
        let url = try XCTUnwrap(
            Theme.tokenContract,
            "The DesignSystem target must bundle its generated token contract."
        )
        let exported = try JSONDecoder().decode(Export.self, from: Data(contentsOf: url))
        XCTAssertEqual(exported.appearance, "light")
        XCTAssertFalse(exported.colors.isEmpty)
        XCTAssertFalse(exported.points.isEmpty)
        XCTAssertEqual(Set(exported.colors.keys), Set(Theme.colors.keys))
        XCTAssertEqual(Set(exported.points.keys), Set(Theme.numbers.keys))

        var environment = EnvironmentValues()
        environment.colorScheme = .light
        for (key, value) in exported.colors {
            let expected = try XCTUnwrap(UInt32(value.dropFirst(), radix: 16))
            let color = try XCTUnwrap(Theme.colors[key]).resolve(in: environment)
            XCTAssertEqual(color.red, Float(expected >> 16) / 255, accuracy: 0.0001, key)
            XCTAssertEqual(color.green, Float((expected >> 8) & 255) / 255, accuracy: 0.0001, key)
            XCTAssertEqual(color.blue, Float(expected & 255) / 255, accuracy: 0.0001, key)
            XCTAssertEqual(color.opacity, 1, accuracy: 0.0001, key)
        }
        for (key, value) in exported.points {
            XCTAssertEqual(Double(try XCTUnwrap(Theme.numbers[key])), value, key)
        }
    }
}
