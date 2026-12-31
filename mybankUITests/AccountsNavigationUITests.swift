import XCTest

final class AccountsNavigationUITests: XCTestCase {
    @MainActor
    func testAccountsToEverydayDetailAndBack() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launch()

        let everyday = app.buttons["accounts.row.everydayAccount"]
        XCTAssertTrue(everyday.waitForExistence(timeout: 10))
        assertMinimumTarget(everyday)
        everyday.tap()

        let title = app.staticTexts["accounts.detail.title"]
        XCTAssertTrue(title.waitForExistence(timeout: 5))
        XCTAssertEqual(title.label, "Everyday Account")
        let balance = app.descendants(matching: .any)["accounts.detail.availableBalance"].firstMatch
        XCTAssertTrue(balance.exists)
        XCTAssertEqual(balance.value as? String, "Credit, plus $4,250.30")
        let woolworths = app.descendants(matching: .any)["accounts.transaction.e1"].firstMatch
        XCTAssertTrue(woolworths.exists)
        XCTAssertTrue(woolworths.label.contains("Woolworths"))
        XCTAssertTrue(woolworths.label.contains("18 August 2026"))
        XCTAssertTrue(woolworths.label.contains("Debit, minus $54.20"))
        let salary = app.descendants(matching: .any)["accounts.transaction.e2"].firstMatch
        XCTAssertTrue(salary.exists)
        XCTAssertTrue(salary.label.contains("Salary"))
        XCTAssertTrue(salary.label.contains("Credit, plus $3,200.00"))
        for id in ["pay", "transfer", "details"] {
            let action = app.buttons["accounts.detail.action.\(id)"]
            XCTAssertTrue(action.exists)
            XCTAssertFalse(action.isEnabled)
            XCTAssertEqual(action.value as? String, "Not yet available")
        }

        let close = app.buttons["accounts.detail.close"]
        assertMinimumTarget(close)
        close.tap()
        XCTAssertTrue(everyday.waitForExistence(timeout: 5))
        XCTAssertFalse(title.exists)
        let savings = app.buttons["accounts.row.netsaverSavings"]
        let card = app.buttons["accounts.row.creditCard"]
        XCTAssertTrue(savings.exists)
        XCTAssertTrue(card.exists)
        XCTAssertLessThan(everyday.frame.minY, savings.frame.minY)
        XCTAssertLessThan(savings.frame.minY, card.frame.minY)
    }

    @MainActor
    func testOtherAccountsAndUnavailableTabsReturnToAccounts() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launch()

        let everyday = app.buttons["accounts.row.everydayAccount"]
        XCTAssertTrue(everyday.waitForExistence(timeout: 10))
        let title = app.staticTexts["accounts.detail.title"]
        let close = app.buttons["accounts.detail.close"]
        app.buttons["accounts.row.netsaverSavings"].tap()
        XCTAssertTrue(title.waitForExistence(timeout: 5))
        XCTAssertEqual(title.label, "Netsaver Savings")
        XCTAssertTrue(app.descendants(matching: .any)["accounts.transaction.s1"].firstMatch.exists)
        XCTAssertFalse(app.descendants(matching: .any)["accounts.transaction.e1"].firstMatch.exists)
        close.tap()
        XCTAssertTrue(title.waitForNonExistence(timeout: 5))

        let accountsTab = app.buttons["shell.tab.accounts"]
        XCTAssertTrue(accountsTab.waitForExistence(timeout: 5))
        let card = app.buttons["accounts.row.creditCard"]
        XCTAssertTrue(card.waitForExistence(timeout: 5))
        XCTAssertTrue((card.value as? String)?.contains("six digits hidden") == true)
        if card.frame.midY >= accountsTab.frame.minY {
            app.scrollViews.firstMatch.swipeUp()
        }
        XCTAssertLessThan(card.frame.midY, accountsTab.frame.minY)
        card.tap()
        XCTAssertTrue(title.waitForExistence(timeout: 5))
        XCTAssertEqual(title.label, "Credit Card")
        XCTAssertTrue(app.staticTexts["No recent transactions"].exists)
        close.tap()

        for name in ["payments", "insights", "messages"] {
            let tab = app.buttons["shell.tab.\(name)"]
            XCTAssertTrue(tab.waitForExistence(timeout: 5))
            assertMinimumTarget(tab)
            tab.tap()
            let placeholder = app.staticTexts["shell.placeholder.\(name)"]
            XCTAssertTrue(placeholder.waitForExistence(timeout: 5))
            XCTAssertEqual(placeholder.label, "Not yet available")
            XCTAssertTrue(tab.isSelected)
            assertMinimumTarget(accountsTab)
            accountsTab.tap()
            XCTAssertTrue(everyday.waitForExistence(timeout: 5))
            XCTAssertTrue(accountsTab.isSelected)
            XCTAssertFalse(title.exists)
        }
    }

    @MainActor
    private func assertMinimumTarget(_ element: XCUIElement) {
        XCTAssertGreaterThanOrEqual(element.frame.width, 44)
        XCTAssertGreaterThanOrEqual(element.frame.height, 44)
    }
}
