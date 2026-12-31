# Data Model: App Shell and Accounts

## Entities and Values

| Entity or value | Fields | Rules |
|---|---|---|
| Account | Stable opaque ID, display name, typed identifier, available AUD balance | Exactly three ordered fixtures as specified below. Never key navigation or tests on financial identifiers. |
| Bank identifier | Fictitious BSB and account number as strings | Preserve leading zeros. Show both full fictitious values on deposit-account rows; no numeric parsing or lookup. |
| Card identifier | Visible first-six and last-four demo digits, plus a six-position mask | Use a 16-position display, with positions 7–12 replaced by mask characters. Do not generate or store the hidden digits. Never pass a raw card number to an accessibility value, log, route or snapshot. |
| Transaction | Stable opaque ID, owning account ID, merchant/description, optional fictitious category/icon role, local calendar date, signed AUD amount | One owning account. Newest date first; use stable fixture order for date ties. Group by date and keep the date available when VoiceOver reads an individual transaction. |
| AUD amount | Signed integer minor units | Format as Australian dollars with two decimals and applicable grouping: positive `+$4,250.30`, negative `−$1,240.10`, zero `$0.00`. Use the same rule for rows, details, transactions and combined balance. |
| Accounts summary | Fixed fictitious greeting and derived aggregate available balance | Sum signed minor units from the same three displayed accounts, including the credit-card balance; do not model or persist a second balance. The starting aggregate displays `+$15,940.75`. |

| Display order | Stable fixture ID | Account | Available balance |
|---|---|---|---|
| 1 | `everydayAccount` | Everyday Account | `+$4,250.30` |
| 2 | `netsaverSavings` | Netsaver Savings | `+$12,930.55` |
| 3 | `creditCard` | Credit Card | `−$1,240.10` |

Everyday Account includes Woolworths (`−$54.20`), Salary (`+$3,200.00`), and Netflix
(`−$15.99`) on deterministic sample dates. Supply distinct fictitious activity for at least
one other account and cover an empty history with a dedicated test fixture. A history does
not calculate its account's balance. No candidate real account or card identifier from the
Figma illustration belongs in fixture data.

## Read Boundary and State

- `AccountsService` exposes the ordered account summaries and account-scoped transactions
  by opaque ID. An account with no activity returns an empty list. A stale/unknown route
  cannot display another account's data; ignore it and leave the list visible.
- Fresh launch: Accounts tab, no detail, fixture list ready without network or sign-in.
- Selecting an account opens only that account's sheet. Closing dismisses the route and
  preserves list order. Returning from a placeholder selects Accounts at its list root.
- No writes, real identity, session, storage, network requests or diagnostic payloads.
