# Quickstart: Validate App Shell and Accounts

Run this guide against the implementation. For the demo's design substitutions, see
the [UI contract](contracts/ui.md).

## Prerequisites and Setup

- Use Xcode 27.3 with its bundled Swift and an iPhone 18 Pro simulator on iOS 27.3 for
  committed snapshots. Use the same Xcode, device and OS on CI; deploy to iOS 27.0.
- In the shared `mybank` scheme's Test action, include the app's hosted XCTest target,
  the DesignSystem token-fidelity XCTest target, and `mybankUITests`. Verify both local
  packages are linked, and the exact `SnapshotTesting` product is linked to `mybankTests` only.
- Confirm Figma assets are stored locally, and confirm the generated theme and JSON
  use only the verified token bindings or newly approved bindings from the design.

From the repository root:

```sh
xcodebuild -version
xcrun swift --version
xcodebuild -project mybank.xcodeproj -scheme mybank -showdestinations
xcodebuild -resolvePackageDependencies -project mybank.xcodeproj -scheme mybank
xcodebuild test -project mybank.xcodeproj -scheme mybank \
  -destination 'platform=iOS Simulator,name=iPhone 18 Pro,OS=27.3' \
  -parallel-testing-enabled NO
```

In Xcode, select the same simulator and run the `mybank` scheme with **Product > Run**.
Verify token-fidelity tests appear in the test report, not only hosted snapshot/unit and
UI tests. On an available iOS 27.0 device or simulator, run the critical path at the
minimum floor; if only 27.3 is locally available, verify the 27.0 build settings and API
availability and record that exact-runtime check separately.

## Architecture Evidence

1. After T008 has generated and registered the token resource, review the two
   `Package.swift` files and the app's linked products against the plan's
   [dependency rules](plan.md#dependency-rules-and-enforcement). Build Core and DesignSystem
   separately for an iOS simulator destination rather than as part of the app scheme.
2. In a disposable checkout, add each forbidden import specified in the plan to a source
   file belonging to its consumer library, one at a time. Use isolated build output so
   the app or sibling library build cannot supply modules to that package. Record the
   compiler's missing-module diagnostic for each probe and a successful build without it.
   Do not include probes in the PR.
3. Before merge, record a separate review of `App/`, `Features/`, and Core against the
   allowed dependency table. Inspect direct type references as well as imports; an
   app-target build cannot rule out folder-level dependencies or mislocated service wiring.

Local compiler evidence (Xcode 27.3, `generic/platform=iOS Simulator`, separate package
copies and derived data): each inserted import failed with `Unable to resolve module
dependency`, and each clean rebuild succeeded after the probe was removed.

| Consumer | Rejected imports |
|---|---|
| Core | `DesignSystem`, `mybank` |
| DesignSystem | `Core`, `mybank` |

Folder-boundary review: `App/mybankApp.swift` constructs the concrete service and router;
Accounts owns fixtures, formatting, and presentation, and imports neither App nor Core.
Core only imports OSLog and DesignSystem has no project dependencies. This is local review
evidence, not a substitute for the implementation PR review.

## Automated Evidence

| Gate | Expected outcome |
|---|---|
| Accounts unit | With a test mock, assert stable order, selected-account isolation, signed AUD and unsigned zero, derived aggregate, 7–12 mask and safe announcement, date grouping/order, and empty history. |
| Token fidelity | Assert accessible `Theme.swift` values match the committed JSON contract for every exported key; include a mapping coverage check. Temporarily alter one generated token, confirm failure, restore and rerun. |
| Snapshots | Compare the Accounts list and Everyday details against reviewed, committed references. Fix fixture dates, locale `en_AU`, layout, text size and appearance. Verify one intentional visible mismatch fails against an existing reference, then restore and rerun with recording off. |
| UI smoke | Launch to Accounts, tap `accounts.row.everydayAccount`, expect the correct title, available balance and transactions, close via `accounts.detail.close`, and verify return to the ordered list. Prove a wrong route or missing expected content fails, then restore and rerun. |

For the new unit tests, also show a known behaviour violation fails before restoring it.
Do not commit intentional failures or accept a missing snapshot reference as red evidence.

Local red-to-green evidence: an incorrect zero aggregate, an empty grouping implementation,
and a missing sheet each failed their targeted tests. Changing `spacing/24` to 25 points
failed fidelity. Increasing snapshot text size failed both image comparisons without changing
the reference files. The restored shared suite passed all nine tests on iOS 27.3. The
unsigned device Release binary reports a 27.0 minimum OS, with Swift 6 and complete strict
concurrency enabled in the effective build settings. Exact iOS 27.0 runtime testing was
unavailable locally.

Both UI tests also passed with the simulator set to maximum Dynamic Type. They cover
all three account routes, the three placeholder tabs, 44-point navigation targets,
disabled-action semantics, card-mask wording, and dates in individual transaction
labels. This checks the accessibility tree, not spoken VoiceOver output.

The list and detail snapshots use 440 × 814 and 440 × 894 point content regions,
respectively, at 3× scale. They exclude native system chrome. To check for generator
drift without overwriting the checked-in theme:

```sh
xcrun swift Packages/DesignSystem/Scripts/generate-theme.swift | \
  cmp - Packages/DesignSystem/Sources/DesignSystem/Theme.swift
```

## Acceptance Walkthrough

1. With networking unavailable, perform three cold launches. Compare the rows and signs
   with the [data model](data-model.md); confirm the fictitious greeting and computed
   aggregate. Confirm both full deposit identifiers are fictitious and the card display
   hides precisely digits 7–12. Observe no sign-in, loading/reconnect prompt, or real data.
2. Select all three accounts in turn. Verify one tap opens the matching title, balance,
   dated newest-first activity or empty message, and each required Everyday transaction.
   Pay, Transfer and Details stay inert. Close each detail and confirm stable list order.
3. Visit all three unavailable tabs and confirm they show a title and “Not yet available”
   with no actions. In each case select Accounts once and check that its list is visible.
4. With colour unavailable, ask five first-time reviewers to identify Salary as a credit
   and Woolworths as a debit. At least four must identify both on their first attempt. Verify
   all rendered amounts and the zero test case match the [format rules](data-model.md).
5. Walk all three journeys with VoiceOver and at the largest supported text size. Verify
   safe identifier announcements, disabled controls, signs in context, preserved information,
   44-point targets, and required contrast against the [UI contract](contracts/ui.md).
   Move VoiceOver focus directly to a transaction without first focusing its date-group
   heading and confirm the row announces its date. Repeat across the date groups.
   Review diagnostic output: no balances, identifiers, transactions or credentials.

Local source and log review found no networking, authentication, persistence, real identifiers,
or credentials. The app subsystem emitted only `App started`; no MASVS control status changed.
The disconnected-device walkthrough, manual VoiceOver and five-reviewer checks, and
implementation PR review still need acceptance evidence.
