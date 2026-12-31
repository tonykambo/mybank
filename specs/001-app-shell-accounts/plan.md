# Implementation Plan: App Shell and Accounts

**Branch**: `spec/001-app-shell-accounts` | **Date**: 2026-12-31 | **Spec**: [spec.md](spec.md)

**Input**: [Feature specification](spec.md) and [bootstrap decisions](../../docs/sdd-inputs/plan-input-001-app-shell.md).
The [product vision](../../.specify/memory/product-vision.md) supplies direction, not requirements.

## Summary

Build the first runnable iOS slice in the existing Xcode project: an app-owned SwiftUI tab
shell, an Accounts list backed by deterministic in-memory data, and an account-specific
transaction sheet. The other three tabs are non-functional placeholders. Bootstrap the two
local packages and verify the feature with unit, token-fidelity, snapshot, and UI tests.

## Technical Context

| Area | Decision |
|---|---|
| Language/Version | Swift 6 language mode with complete strict concurrency for code owned by this project. Verified local compiler: Swift 6.4.4, bundled with Xcode 27.3. |
| Dependencies | SwiftUI, Observation, Foundation, OSLog; local `Core` and `DesignSystem` products. Pin `swift-snapshot-testing` `1.19.7` in the hosted test target only; confirm with Xcode 27 on first implementation build. |
| Storage | Immutable feature-local fixtures for the lifetime of the process; no persistence, Keychain use, or networking. |
| Testing | XCTest for view-model and token-fidelity tests; SnapshotTesting for list and detail; one XCUITest smoke flow. [Quickstart](quickstart.md) defines additional manual acceptance checks. |
| Target platform | iOS 27.0 minimum on app, test targets, and local packages; use Xcode 27 and nothing introduced after iOS 27.0 without a compatible fallback. |
| Project type | Native retail-banking demo app, iPhone first. |
| Performance and scale | Show the three fixtures on the initial Accounts render with no I/O, loading state, or pagination. Verify three offline launches rather than imposing a timing target absent from the spec. |
| Constraints | No auth, backend, real numbers or customer data, analytics, transfers, or persistence. Only design-bound semantic values enter `Theme.swift`; no temporary Figma URLs in the product. |

## Constitution Check

| Principle | Pre-research decision and post-design verification gate |
|---|---|
| 1. Platform | Pass by design. Existing project reports a 27.3 floor and Swift 5 mode; set 27.0 and Swift 6 strict concurrency explicitly in implementation and inspect all target settings. |
| 2. Architecture | Pass by design. App owns concrete dependency wiring and tab selection. Accounts owns its models, service, view model, and router. The [dependency rules](#dependency-rules-and-enforcement) define compiler and PR-review gates. |
| 3. Design fidelity | Pass with the approved content and action decisions in the [UI contract](contracts/ui.md). Accounts and detail frames were read from Figma. Verify any missing semantic binding with design before implementing the affected styling; do not infer tokens from pixels or literal values. |
| 4. Security | Pass. Use obviously fictitious identifiers and do not materialize hidden card digits. No sensitive payloads in logs. No status-changing control triggers identified; verify scoped checks against the [MASVS mapping](../../docs/security/masvs-mapping.md) and update that mapping only if a status changes. |
| 5. Accessibility | Pass by design. Cover Dynamic Type, VoiceOver, 44-point targets, appropriate token contrast, and signed amounts independent of colour. Use the actual frame bindings and verify rendered contrast and readability. |
| 6. Testing | Pass by design. Unit, token, snapshot, and UI gates are explicit, with red-then-green evidence for each new type. |
| 7. Workflow | Pass. This step writes Markdown only. Have the spec and plan reviewed by PR before implementation; tick tasks as they complete and stop on discrepancies not covered by the recorded decisions. |

Post-design review found no requested constitution exception. The gates above are
implementation acceptance criteria, not claims that the starter app already passes them.

## Project Structure

### Documentation (this feature)

```text
specs/001-app-shell-accounts/
  spec.md
  plan.md
  research.md
  data-model.md
  quickstart.md
  contracts/ui.md
  tasks.md                 # Future output of /speckit-tasks
```

### Source Code (repository root)

```text
mybank.xcodeproj/          # Existing project.xcproj; retain its native format
mybank/
  App/                     # App entry, TabView, shell placeholder, concrete wiring
  Features/Accounts/
    Models/                # Account, identifier, Transaction, and presentation values
    Services/              # AccountsService and InMemoryAccountsService
    ViewModels/            # AccountsViewModel and feature router/route
    Views/                 # Accounts list, rows, detail sheet and transaction groups
  Assets.xcassets/         # Approved first-slice Figma icon assets
Packages/
  Core/                    # Package.swift and Sources/Core/ logging only
  DesignSystem/            # Package.swift, Theme.swift, tokens.json resource and XCTest
mybankTests/               # Hosted Accounts unit and snapshot tests plus references
mybankUITests/             # List-to-detail-and-close smoke test
```

**Structure Decision**: Keep the existing app and test targets. Move the starter app entry
into `App/` and replace its placeholder content rather than adding a second app entry.
Register the two local package products in the existing project. Keep the fixture store in
Accounts; reconsider promotion only when a second feature actually needs it.

### Dependency Rules and Enforcement

These are the allowed production dependencies for this slice, in addition to the system
frameworks each consumer needs. Test-only dependencies stay in test targets.

| Consumer | Allowed project dependencies | Prohibited |
|---|---|---|
| `App/` | Accounts' entry, router, and concrete service for composition; Core and DesignSystem public products | Own Accounts domain logic or move its fixture store into the app shell. |
| `Features/Accounts/` | Accounts-owned models and service protocol; DesignSystem public UI and tokens | Depend on `App/`, another feature, or Core in this slice; construct concrete services outside `App/`. |
| `Packages/Core` | None; non-UI system APIs for logging | Depend on DesignSystem, the app or any feature; import SwiftUI. |
| `Packages/DesignSystem` | None; system UI APIs | Depend on Core, the app or any feature. |

**Compiler gate:** Core and DesignSystem are separate library targets with neither a
dependency on the other nor access to the app module. Link both products into the app, not
the reverse. Each package must build in isolation for iOS. In a disposable checkout, a
temporary forbidden import in each package direction (`Core` from DesignSystem and
`DesignSystem` from Core) and an `import mybank` in each library must fail with a
missing-module diagnostic. Repeat the affected build after removing each probe to confirm
the clean source passes. Record the results in the implementation PR; do not commit probes.

**PR-review gate:** `App/` and Accounts share the `mybank` target. The target graph
cannot enforce folder boundaries or prevent direct references between features in a
shared target. Before merge, review changed imports, type references, and concrete service
construction against the table: no Accounts-to-App or Accounts-to-Core references, no
references between features, and only `App/` constructs and injects concrete services in
production. Review also rejects Core's use of SwiftUI, which is an SDK module rather than
a package dependency.
Treat each violation as a merge blocker, not as compiler-enforced isolation.

## Implementation Sequence

1. Establish the iOS 27 project, shared `mybank` scheme and buildable local package
   scaffolds. Make their XCTest targets available in the scheme's Test action alongside
   the hosted and UI targets. Do not register an unavailable token resource in the scaffold.
2. Bootstrap the design contract from the union of verified Semantic bindings for the two
   selected frames. Preserve Figma keys, type, mode and typed value in
   `Packages/DesignSystem/Sources/DesignSystem/Resources/tokens.json`; derive public Swift
   names with a deterministic, collision-checked mapping. Generate `Theme.swift` with an
   sRGB SwiftUI `Color` extension and `CGFloat` spacing/radius namespaces. Include verified
   type roles for the two screens, mapped to Dynamic Type; verify font assets and semantic
   bindings for any required values not present in the captured selection. Never label this
   slice export as a full collection. Register the token resource after export, then run
   the isolated package builds and forbidden-import compiler probes. No Figma access is
   required at runtime or test time.
3. Use a typed feature-private `AccountsService` read boundary and an immutable synchronous
   in-memory implementation. Inject it into a `@MainActor @Observable` Accounts view
   model. Prepare signed amounts, safe identifier presentation, and dated transaction groups
   outside views. A separate main-actor observable feature router owns the selected account
   route and dismissal. App composes it and clears the Accounts detail route when switching
   away from Accounts. Static placeholder views have no view model.
4. Implement the [UI contract](contracts/ui.md). Use Figma geometry, component roles and
   exact approved icons, adapting for safe areas and Dynamic Type. Bundle exported assets
   locally, tint via their bound semantic roles, and do not recreate system status indicators.
   Review snapshots against Figma with the approved content substitutions; use the
   [quickstart](quickstart.md) for all acceptance checks.

## Complexity Tracking

No constitutional exceptions or excess layers. No HTTP, persistent storage, shared Accounts
domain module, second application target, or speculative backend contracts.

\