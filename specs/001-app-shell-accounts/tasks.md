# Tasks: App Shell and Accounts

**Input**: [spec.md](spec.md), [plan.md](plan.md), [research.md](research.md),
[data-model.md](data-model.md), [UI contract](contracts/ui.md), and [quickstart.md](quickstart.md).

**Tests**: The plan and constitution require red-then-green evidence for unit, token-fidelity,
snapshot, and UI tests. Write planned tests before implementing the behaviour they cover.
Where a type doesn't exist yet, scaffold the minimum compiling interface before proving red;
a compile error or missing snapshot reference alone is not meaningful red evidence.

## Format and Paths

`- [ ] TNNN [P?] [USn?] Description with exact repository-relative path(s)`

`[P]` identifies work that can run alongside the peers named under Parallel Opportunities
once its prerequisites are met. `[USn]` maps to the numbered P1 story in the spec.
Use the existing project and targets. Only tick a task when its work and stated checks pass.

## Phase 1: Setup (Shared Infrastructure)

- [X] T001 Confirm PR review of the spec and plan and use `specs/001-app-shell-accounts/spec.md`, `specs/001-app-shell-accounts/plan.md`, and `specs/001-app-shell-accounts/contracts/ui.md` as release intent; stop on conflicts not covered by the recorded Figma decisions.
- [X] T002 Set iOS 27.0, Swift 6, and complete strict concurrency for app and test targets in `mybank.xcodeproj/project.xcproj`; retain the project's native format and confirm the existing `mybank` scheme and iOS 27 simulator destination.
- [X] T003 [P] Create the iOS 27.0 Swift 6 Core library in `Packages/Core/Package.swift` and its logging-only API in `Packages/Core/Sources/Core/AppLogger.swift`; use OSLog without financial values, identifiers, transactions, or credentials and add no other infrastructure.
- [X] T004 [P] Scaffold the iOS 27.0 Swift 6 DesignSystem library and XCTest target in `Packages/DesignSystem/Package.swift` with minimal compilable source files in `Packages/DesignSystem/Sources/DesignSystem/` and `Packages/DesignSystem/Tests/DesignSystemTests/`. Keep it independent of Core and defer token resource registration until the resource exists in T008.
- [X] T005 Link local Core and DesignSystem to the app and exact `SnapshotTesting` 1.19.7 to `mybankTests` only in `mybank.xcodeproj/project.xcproj`. Make `mybank.xcodeproj/xcshareddata/xcschemes/mybank.xcscheme` run hosted, DesignSystem, and UI tests; verify Xcode 27 resolves the dependency and retain `mybank.xcodeproj/project.xcworkspace/xcshareddata/swiftpm/Package.resolved`. Defer isolated package builds and forbidden-import compiler probes to T009.

## Phase 2: Foundational (Blocking Prerequisites)

- [X] T006 Verify Figma Accounts `132:9444` and detail `132:9452` bindings against `specs/001-app-shell-accounts/contracts/ui.md` and `specs/001-app-shell-accounts/research.md` before exporting. Use the verified Semantic subset and the approved demo substitutions documented in the UI contract; do not assume a full token collection or copy raw reference-code fallbacks.
- [X] T007 Write the fidelity XCTest in `Packages/DesignSystem/Tests/DesignSystemTests/TokenFidelityTests.swift`; check coverage, typed values, and sRGB components for every exported key. Build a minimal seam if needed and prove a real value discrepancy fails.
- [X] T008 Export the verified keys, types, modes, and values to `Packages/DesignSystem/Sources/DesignSystem/Resources/tokens.json` and register the resource in `Packages/DesignSystem/Package.swift`; add reproducible, collision-checked generation in `Packages/DesignSystem/Scripts/generate-theme.swift` and generate `Packages/DesignSystem/Sources/DesignSystem/Theme.swift` with sRGB `Color`, `CGFloat` spacing/radius, and Dynamic Type roles. Verify deterministic output and run T007 green without Figma access.
- [X] T009 After T008, run and record clean isolated package builds and the forbidden-import compiler probes in `specs/001-app-shell-accounts/quickstart.md`. Confirm token tests appear in the shared scheme's results and establish normal non-recording snapshot runs on the pinned simulator, locale, appearance, text size, dimensions, and fixture dates using `mybank.xcodeproj/xcshareddata/xcschemes/mybank.xcscheme`.

**Checkpoint**: The project, package/test wiring, and verified design contract are ready.

## Phase 3: User Story 1 - See my accounts (Priority: P1, MVP)

**Goal**: Start offline on the ordered account list with the approved greeting and combined
balance, signed row amounts, and display-safe identifiers.

**Independent test**: On three fresh launches with networking unavailable, verify the three
specified rows, order, balances, right alignment at default text size, and identifiers.
Check the combined `+$15,940.75` without opening a detail or switching tabs.

### Tests for User Story 1

- [X] T010 [P] [US1] Write mock-driven tests in `mybankTests/AccountsListViewModelTests.swift` and the protocol double in `mybankTests/StubAccountsService.swift`: assert stable order, signed AUD including unsigned zero, combined balance, full fictitious deposit identifiers, and card masking for positions 7–12 with no hidden digits exposed.
- [X] T011 [P] [US1] Write the list UI-contract snapshot in `mybankTests/AccountsListSnapshotTests.swift`; review the reference in `mybankTests/__Snapshots__/AccountsListSnapshotTests/` against Figma with approved sample content, then demonstrate a mismatch and restore the expected render. Keep comparison mode non-recording.

### Implementation for User Story 1

- [X] T012 [US1] Define opaque account IDs and summaries, tagged bank/card identifiers, integer minor-unit amounts, and the shared transaction model in `mybank/Features/Accounts/Models/Account.swift`, `mybank/Features/Accounts/Models/AccountIdentifier.swift`, `mybank/Features/Accounts/Models/AUDAmount.swift`, and `mybank/Features/Accounts/Models/Transaction.swift`. Store only visible fictitious card digits plus the mask; reserve no hidden digits.
- [X] T013 [US1] Add ordered account reads and account-scoped history reads to `mybank/Features/Accounts/Services/AccountsService.swift`, with fixed account fixtures and an empty-history default in `mybank/Features/Accounts/Services/InMemoryAccountsService.swift`. Return data synchronously with no I/O.
- [X] T014 [US1] Inject the service into `mybank/Features/Accounts/ViewModels/AccountsViewModel.swift`; keep list state on the main actor and format `en_AU` amounts, sign, zero, signed aggregate, and accessible safe identifiers outside views. Prove T010 red against an incorrect result, then green.
- [X] T015 [US1] Render the verified Figma layout, stable row identifiers, approved header and right-aligned balances in `mybank/Features/Accounts/Views/AccountsListView.swift` and `mybank/Features/Accounts/Views/AccountRowView.swift`; use semantic tokens and accessibility semantics rather than hard-coded values or colour alone.
- [X] T016 [US1] Move the app entry from `mybank/mybankApp.swift` to `mybank/App/mybankApp.swift`, replace `mybank/ContentView.swift`, and wire Accounts at launch with the concrete in-memory service. Complete T011's mismatch/green proof and run the independent offline list check.

**Checkpoint**: The app opens offline to the list; detail and tabs are not needed to demo this increment.

## Phase 4: User Story 2 - See an account's transactions (Priority: P1)

**Goal**: Open the selected account's sheet with its available balance, recent dated activity,
and visible but disabled Pay, Transfer and Details controls.

**Independent test**: Open each account from the list, check the selected title, balance,
own history and date/sign details, then close and verify list order. Exercise empty
history with a test fixture and confirm that the three disabled controls do nothing.

### Tests for User Story 2

- [X] T017 [P] [US2] Write `mybankTests/AccountsDetailViewModelTests.swift` using the mock service to verify selected-account isolation, newest-first date groups, stable ties, signed amounts, empty history, and stale-route handling without showing another account's data.
- [X] T018 [P] [US2] Write the detail UI-contract snapshot in `mybankTests/AccountDetailSnapshotTests.swift`; review the reference in `mybankTests/__Snapshots__/AccountDetailSnapshotTests/` against Figma with approved content and disabled actions, then demonstrate a mismatch and restore it with recording off.
- [X] T019 [P] [US2] Write one end-to-end XCTest UI smoke flow in `mybankUITests/AccountsNavigationUITests.swift` for list → Everyday details → close using the contract identifiers; demonstrate failure for missing/wrong detail and restore to green.

### Implementation for User Story 2

- [X] T020 [P] [US2] Build deterministic account-scoped activity in `mybank/Features/Accounts/Services/TransactionFixtures.swift`, including Woolworths, Salary and Netflix with the exact spec amounts, distinct activity for another account, and stable opaque IDs, sample dates and same-day fixture order.
- [X] T021 [P] [US2] Export needed exact detail assets to `mybank/Assets.xcassets/DetailIcons/` from Account Detail `132:9452`. Check asset roles and nonempty exports, use semantic tinting, omit simulated system chrome, and leave no temporary Figma URLs.
- [X] T022 [US2] Add a typed main-actor route and observable router in `mybank/Features/Accounts/ViewModels/AccountsRoute.swift` and `mybank/Features/Accounts/ViewModels/AccountsRouter.swift`; inject transaction fixtures in `mybank/App/mybankApp.swift` and add account-specific detail presentation to `mybank/Features/Accounts/ViewModels/AccountsViewModel.swift`. Group by fixed Australian-English dates, maintain tie order, handle empty and unknown cases, and run T017 red then green.
- [X] T023 [US2] Build the dismissible sheet UI in `mybank/Features/Accounts/Views/AccountDetailView.swift`, `mybank/Features/Accounts/Views/TransactionGroupView.swift`, and `mybank/Features/Accounts/Views/TransactionRowView.swift`; implement the title and balance, visual date headings, merchant and signed amounts, empty message, and visibly and verbally unavailable action controls with no callbacks or effects. Include the date in each transaction's direct VoiceOver announcement.
- [X] T024 [US2] Forward row and close intents via the feature router from `mybank/Features/Accounts/Views/AccountsListView.swift`; present only the selected account and return to the stable list. Finish T018 and T019 red-then-green checks and verify all accounts independently of the placeholder tabs.

**Checkpoint**: The list-to-detail flow is runnable and verified without tab integration.

## Phase 5: User Story 3 - Navigate the app (Priority: P1)

**Goal**: Offer four ordered tabs with three clearly unavailable destinations and one-tap
return to the Accounts list.

**Independent test**: From Accounts, visit Payments, Insights and Messages without opening
an account. Verify the selected destination shows its name and “Not yet available”, offers
no feature actions, and returns to the list in one tab selection. Also check that a
previously selected detail doesn't reappear after changing tabs.

### Implementation and Contract Check for User Story 3

- [X] T025 [P] [US3] Create static named destinations in `mybank/App/UnavailableFeatureView.swift` with “Not yet available” and no controls or view model; use a placeholder frame if one exists, not a future feature design.
- [X] T026 [P] [US3] Export the exact wallet, credit-card, lightbulb and message-circle artwork from Figma tab component `91:975` to `mybank/Assets.xcassets/TabIcons/`; knowingly replace the original SF Symbols decision, keep semantic selected and inactive tints, and check local asset files.
- [X] T027 [US3] Compose the SwiftUI `TabView` and selection enum in `mybank/App/AppTabView.swift` and `mybank/App/AppTab.swift`: Accounts by default, then Payments, Insights and Messages, with the specified accessible names, selection state and contract identifiers.
- [X] T028 [US3] Wire the tab shell in `mybank/App/mybankApp.swift`; clear the Accounts detail route when leaving Accounts and keep other tabs isolated. Run the independent UI-contract walkthrough in `specs/001-app-shell-accounts/quickstart.md` from the account list and verify the existing list-to-detail smoke test still passes.

**Checkpoint**: All three stories are available in the integrated walking skeleton.

## Phase 6: Polish & Cross-Cutting Concerns

- [ ] T029 [P] Run the accessibility and no-colour walkthrough in `specs/001-app-shell-accounts/quickstart.md`: all three journeys with VoiceOver and maximum Dynamic Type, date announced on direct transaction focus, 44-point targets, rendered contrast, no hidden card digits announced, and at least four of five first-time reviewers correctly identifying the named credit and debit without colour.
- [X] T030 [P] Verify offline, no authentication, no persistence, obviously fictitious data, no sensitive log output and no credentials against `docs/security/masvs-mapping.md`. If a control status changes, document it in that mapping in the same PR; otherwise leave the mapping unchanged.
- [ ] T031 Run the full shared-scheme test suite and offline walkthrough in `specs/001-app-shell-accounts/quickstart.md`; verify token, unit, snapshot and UI results, release build settings, iOS 27.0 availability, and acceptance for FR-001–FR-009 and SC-001–SC-005. Require the dependency review and compiler evidence in the implementation PR. Record exact-runtime coverage separately if only the 27.3 simulator is available.

## Dependencies & Execution Order

### Phase and story dependencies

`Setup → Foundational → US1 (MVP) → US2 → US3 integration → final validation`

- Setup: T002 follows the review gate T001. T003 and T004 can run independently after
  target policy is set; T005 follows both packages. Foundation: T006–T009 run in order.
- US1 needs the foundation only. US2 uses the US1 model, service and list entry; author its
  checks as separate work, then integrate the detail route from US1. US3 placeholder and
  asset work need only the foundation; integrate T027–T028 after T024 to preserve the app
  composition and detail lifecycle. The final gate T031 follows T029 and T030.
- Story test tasks start by authoring expectations. Their red/green evidence completes as
  the referenced implementation becomes testable. Keep evidence scoped to each story.

### Parallel Opportunities

| Phase | Independent work once prerequisites are ready |
|---|---|
| Setup | T003 Core and T004 DesignSystem use separate package directories. |
| US1 | T010 mock and list unit expectations alongside T011 list snapshot expectations. |
| US2 | T017 detail unit, T018 detail snapshot, and T019 UI smoke expectations use separate files; T020 fixtures and T021 asset exports can also be authored independently after test expectations are in place. |
| US3 | T025 placeholder content and T026 tab assets use separate paths; T027 consumes both, then T028 edits the composition root. |
| Polish | T029 accessibility/acceptance and T030 security review can run independently on the completed feature. |

## Implementation Strategy

1. **MVP:** Deliver through T016. Demo and validate the offline list without depending
   on transaction details or tabs.
2. **Incremental:** Deliver through T024 for detail, then T028 for the tab shell. Run
   the story checkpoint independently after each increment.
3. **Release:** Complete T029–T031 before merge; all three P1 stories are required for
   this release. Do not treat the list-only MVP as feature completion.

## Phase 7: Convergence

- [ ] T032 Perform and record three cold launches with networking unavailable and exercise all three primary journeys, comparing account order, sample identifiers and balances, and the absence of sign-in, loading errors, or reconnect prompts against the quickstart, per FR-001, FR-008, SC-001 and T031 (partial).
- [ ] T033 Perform and record the manual VoiceOver walkthrough for all three journeys at maximum Dynamic Type. Check direct transaction focus for the spoken date, safe card masking, disabled actions, readable content, 44-point targets and rendered contrast, per FR-009, SC-005, T029 and Constitution Principle 5 (partial).
- [ ] T034 Prevent stale or unknown account routes from presenting an empty sheet in `mybank/Features/Accounts/Views/AccountsListView.swift` and the feature routing layer. Add a regression test proving the list stays visible with no detail presented for an unknown ID and a valid account still opens, per T017, T022 and the plan's data model (partial).
- [ ] T035 Run and record the no-colour check with five first-time reviewers, counting how many identify both Salary as a credit and Woolworths as a debit on their first attempt; require at least four, per SC-004 and T029 (partial).
- [ ] T036 Add the already verified typography roles to the DesignSystem token contract and generator, including role-to-Dynamic-Type mappings, and extend fidelity checks to cover them. Preserve the approved system-font and display-balance substitutions unless new Figma bindings are verified, per T008 and the plan's design-contract decision (partial).
- [ ] T037 Include the isolated package compiler results and current App/Accounts dependency-boundary evidence in the implementation PR, obtain and record the review, and retain the documented distinction between iOS 27.0 build compatibility and runtime coverage, per T031 and the plan's PR-review gate (partial).
- [ ] T038 Align `mybankTests/AccountsListViewModelTests.swift` and `mybankTests/AccountsDetailViewModelTests.swift` with the plan's XCTest choice, preserving all mock-driven cases and verifying the hosted shared-scheme run, per the plan's testing-framework decision (contradicts).
