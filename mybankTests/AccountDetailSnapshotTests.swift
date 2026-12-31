import SnapshotTesting
import SwiftUI
import XCTest
@testable import mybank

final class AccountDetailSnapshotTests: XCTestCase {
    @MainActor
    func testEverydayDetail() throws {
        let viewModel = AccountsViewModel(service: InMemoryAccountsService(history: TransactionFixtures.history))
        let detail = try XCTUnwrap(viewModel.detail(for: "everydayAccount"))
        let view = AccountDetailView(detail: detail) {}
            .environment(\.locale, Locale(identifier: "en_AU"))
            .environment(\.colorScheme, .light)
            .environment(\.dynamicTypeSize, .large)
        assertSnapshot(
            of: view,
            as: .image(layout: .fixed(width: 440, height: 894), traits: .init(displayScale: 3)),
            record: .never
        )
    }
}
