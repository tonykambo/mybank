//
//  mybankApp.swift
//  mybank
//
//  Created by Tony Kambourakis on 31/12/2026.
//

import Core
import SwiftUI

@main
struct mybankApp: App {
    @State private var accounts = AccountsViewModel(
        service: InMemoryAccountsService(history: TransactionFixtures.history)
    )
    @State private var accountsRouter = AccountsRouter()

    var body: some Scene {
        WindowGroup {
            AppTabView(
                accounts: AccountsListView(viewModel: accounts, router: accountsRouter),
                onLeaveAccounts: accountsRouter.close
            )
            .preferredColorScheme(.light)
            .onAppear { AppLogger.started() }
        }
    }
}
