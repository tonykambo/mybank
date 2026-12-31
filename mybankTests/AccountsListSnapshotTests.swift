import SnapshotTesting
import SwiftUI
import XCTest
@testable import mybank

final class AccountsListSnapshotTests: XCTestCase {
    @MainActor
    func testAccountsOverview() {
        let viewModel = AccountsViewModel(service: InMemoryAccountsService())
        let view = AccountsListView(viewModel: viewModel, router: AccountsRouter())
            .environment(\.locale, Locale(identifier: "en_AU"))
            .environment(\.colorScheme, .light)
            .environment(\.dynamicTypeSize, .large)
        assertSnapshot(
            of: view,
            as: .image(layout: .fixed(width: 440, height: 814), traits: .init(displayScale: 3)),
            record: .never
        )
    }
}
