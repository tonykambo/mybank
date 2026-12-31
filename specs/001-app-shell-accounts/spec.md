# Feature Specification: App Shell and Accounts

**Feature Branch**: `specs/001-app-shell-accounts`

**Created**: 2026-12-31

**Status**: Draft

**Input**: First MyBankApp release slice: show sample accounts and their recent transactions,
and provide navigation to clearly labelled placeholders for later features.

## Clarifications

### Session 2026-12-31

- Q: Which digits, if any, may remain visible in the masked BSB and account number? → A: Show the full fictitious BSB and account number for Everyday Account and Netsaver Savings. For Credit Card, mask only card-number digits 7 through 12, counting from the left.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - See my accounts (Priority: P1)

As a customer, I want to see my accounts and balances as soon as I open the app so I can tell
where my money is and what I owe.

**Why this priority**: Seeing account balances at a glance is the primary purpose of this release.

**Independent Test**: Launch the app offline and verify the three account rows without opening
an account or switching tabs.

**Acceptance Scenarios**:

1. **Given** a fresh launch, **When** the app opens, **Then** Accounts is selected and the list
   shows Everyday Account (`+$4,250.30`), Netsaver Savings (`+$12,930.55`), and Credit Card
   (`−$1,240.10`), in that order, beneath a fictitious greeting and a combined available
   balance of `+$15,940.75`.
2. **Given** the account list, **When** the customer reads any row, **Then** it shows the account
   name and a right-aligned balance. The Everyday Account and Netsaver Savings rows show
   their full fictitious BSB and account number; the Credit Card row shows the fictitious
   card number with only digits 7 through 12 hidden, instead of a BSB and account number.
3. **Given** the customer has already viewed the list, **When** they return to it or relaunch
   the app, **Then** the three accounts appear in the same order.

---

### User Story 2 - See an account's transactions (Priority: P1)

As a customer, I want to open an account and see its available balance and recent transactions
so I can understand what came in and what went out.

**Why this priority**: The balance gives the current position; the transaction history gives
customers the detail they need to understand it.

**Independent Test**: From Accounts, open each of the three accounts and verify its title,
available balance, and recent activity without using the other tabs.

**Acceptance Scenarios**:

1. **Given** the account list, **When** the customer selects an account, **Then** its name
   appears as the title, its available balance appears directly beneath the title, and only
   that account's recent transactions are shown, newest first. Each transaction shows its
   merchant or description and amount, with its date identified by a visible date-group
   heading and available to a screen reader on the individual transaction.
2. **Given** the Everyday Account details, **When** the customer scans the recent transactions,
   **Then** they can find Woolworths (`−$54.20`), Salary (`+$3,200.00`), and Netflix (`−$15.99`)
   with their dates, and distinguish credits from debits without relying on colour.
3. **Given** account details are open, **When** the customer goes back, **Then** the Accounts
   list is available again in the original order.
4. **Given** account details are open, **When** the customer encounters Pay, Transfer, and
   Details, **Then** all three are visible and identified as unavailable, and none can be
   activated.

---

### User Story 3 - Navigate the app (Priority: P1)

As a customer, I want to see the main areas of the app and know which ones I can use now.

**Why this priority**: Clear navigation sets expectations without presenting unfinished
features as usable.

**Independent Test**: Select each tab from the app's primary navigation and verify its
destination without opening account details.

**Acceptance Scenarios**:

1. **Given** the app is on Accounts, **When** the customer selects Payments, Insights, or
   Messages, **Then** the selected tab shows its name and a clear “Not yet available” message,
   and offers no actions for that feature.
2. **Given** any placeholder is open, **When** the customer selects Accounts, **Then** the
   Accounts list is shown.

### Edge Cases

- **No connection**: A launch and all three primary journeys work offline without sign-in,
  loading errors, or requests to reconnect.
- **No recent activity**: If a sample account has no recent transactions, its title and
  available balance still appear, with “No recent transactions” in place of the list.
- **Zero amount**: A zero balance or transaction amount appears as `$0.00`, without a
  plus or minus sign, and is not presented as a credit or debit.
- **Masking across views**: If the credit card number is shown or read aloud anywhere in this
  slice, digits 7 through 12 remain hidden and cannot be revealed.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: On a fresh launch, the app MUST show the Accounts list without requiring sign-in
  or a network connection.
- **FR-002**: The list MUST show Everyday Account (`+$4,250.30`), Netsaver Savings
  (`+$12,930.55`), and Credit Card (`−$1,240.10`) in that order. Each row MUST show its name,
  the identifier information specified in FR-007, and a right-aligned balance. The order
  MUST stay the same across visits and launches. Above the rows, the screen MUST show a
  fictitious greeting and a combined available balance equal to the sum of the three
  signed balances (`+$15,940.75` for the specified accounts).
- **FR-003**: Selecting any row MUST show that account's title, its available balance directly
  below the title, and only its recent transactions. Customers MUST be able to return to
  the list from account details. Pay, Transfer, and Details MUST be visible and identified
  as unavailable both visually and to screen readers. None can be activated or initiate
  any action.
- **FR-004**: The app MUST list recent transactions newest first and show the merchant or
  description and amount for each. A visible date-group heading MUST identify the date of
  every transaction in the group. Everyday Account MUST include Woolworths
  (`−$54.20`), Salary (`+$3,200.00`), and Netflix (`−$15.99`). An empty history MUST show
  “No recent transactions” instead of a list.
- **FR-005**: The tab bar MUST offer Accounts, Payments, Insights, and Messages in that order.
  Payments, Insights, and Messages MUST each open a named placeholder with “Not yet available”
  and no feature actions. Selecting Accounts from any placeholder MUST show the account list.
- **FR-006**: Every balance and transaction amount MUST display in AUD with a dollar symbol,
  thousands separators where applicable, and exactly two decimal places. Positive amounts
  MUST show a leading `+` and be visually distinct from debits; negative amounts MUST show a
  leading `−`. The distinction MUST be readable without colour. Zero MUST display as `$0.00`.
- **FR-007**: Everyday Account and Netsaver Savings MUST show the full fictitious BSB and
  account number. Credit Card MUST show the fictitious card number instead of a BSB and
  account number. Only card-number digits 7 through 12, counted from the left regardless of
  spacing, MUST be masked; all other card digits MUST remain visible. The app MUST NOT
  display, announce, or offer to reveal the hidden digits.
- **FR-008**: All account and activity data MUST be obviously fictitious and available for
  demonstration only. The slice MUST work offline, without a backend, sign-in, or collection
  of real customer data.
- **FR-009**: Customers MUST be able to navigate the tabs, select an account, and return to the
  list using a screen reader. Account names, displayed identifiers, balances, and transaction
  details MUST remain readable at the largest supported text size. A screen reader MUST
  announce the date when an individual transaction receives focus, without requiring the
  customer to focus the group heading first.

### Key Entities *(include if feature involves data)*

- **Account**: A fictitious account with a display name, available balance in AUD, and its own
  recent transaction history. The identifier is a BSB and account number for Everyday Account
  and Netsaver Savings, or a card number for Credit Card.
- **Transaction**: A fictitious activity entry for exactly one account, with a merchant or
  description, date, and signed AUD amount.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: On each of three fresh offline launches, all three sample accounts appear in
  the specified order with their correct balances, both fictitious bank-account identifiers
  shown in full on each bank-account row, and only credit card digits 7 through 12 masked.
  The fictitious greeting and combined balance of `+$15,940.75` appear above the rows.
- **SC-002**: Each of the three accounts opens with one selection from the list and shows the
  matching available balance and history, or the defined empty message if it has no activity.
  All three named example transactions are visible in Everyday Account's history. On each
  account detail screen, Pay, Transfer, and Details are visible but unavailable.
- **SC-003**: All three unavailable tabs communicate their status without offering feature
  actions, and the customer can get back to the Accounts list with one tab selection.
- **SC-004**: Across all displayed amounts and the zero-amount test case, 100% use the AUD
  display rules. With colour unavailable, at least four of five first-time reviewers correctly
  identify the Salary entry as a credit and Woolworths as a debit on their first attempt.
- **SC-005**: A screen-reader walkthrough can complete all three journeys without announcing
  hidden credit card digits, and announces the date on direct focus of each transaction.
  At the largest supported text size, no required account or transaction information is lost.

## Assumptions

- The examples belong to Everyday Account. The other accounts' sample transactions and all
  sample dates are fictitious; no specific dates or history length are required.
- The displayed account-list balance is the same available balance shown on the details page.
  Recent activity is a fixed sample, not a live feed or a computed running balance.
- All identifiers are fictitious. This release adds no reveal flow for the masked credit
  card digits.
- This release has no external data dependencies. Payments, Insights, and Messages are
  navigation placeholders only. Those features, later product-vision slices, authentication,
  real data, real money movement, and backend connectivity are out of scope.
