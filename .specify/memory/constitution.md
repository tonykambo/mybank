<!--
Sync Impact Report
Version change: unratified template -> 1.0.0 (initial ratification)
Modified principles: none previously ratified
Added principles: 1. Platform Pin; 2. Architecture; 3. Design Fidelity;
4. Security (Banking Baseline); 5. Accessibility; 6. Testing Gate;
7. Process and Workflow Conduct
Added sections: Project Scope, Compliance Review; Governance established
Removed sections: none; unfilled template slots replaced
Follow-up TODOs: none
-->
# MyBankApp Constitution

## Core Principles

### 1. Platform Pin

- The app MUST target iOS 27 and use Xcode 27 with its bundled Swift toolchain and strict
  concurrency checking enabled.
- The app UI MUST use SwiftUI only and MUST NOT use iOS 28 APIs.

### 2. Architecture

- Use pragmatic MVVM: view models MUST be `@MainActor` and `@Observable` and serve as the
  testable boundary for view logic. Static views MUST NOT have empty view models.
- Organize feature code under `Features/<Name>/` in `Views`, `ViewModels`, `Models`, and
  `Services` folders as needed. Features MUST NOT import each other.
- Build new code feature-local first. When a second feature needs it, move it to the
  appropriate local Swift package: `Packages/Core` for networking, Keychain, authentication,
  persistence, and logging; `Packages/DesignSystem` for design tokens and shared UI
  components. MUST NOT move code into a shared package in anticipation of reuse.
- Inject protocol-typed dependencies through initializers. Wire concrete implementations
  only in the `App/` composition root. The
  [Swift app architecture skill](../../.agents/skills/swift-app-architecture/SKILL.md)
  elaborates these rules.

### 3. Design Fidelity

- Figma is the sole source of design truth. Implement screens from their designed Figma
  frames; MUST NOT invent layouts from spec text.
- Design tokens MUST enter code only through the generated `tokens.json` contract and
  `Theme.swift`. Token-fidelity tests MUST verify that contract.
- Views MUST use semantic tokens such as `Color.textPrimary`, `Spacing.md`, and `Radius.lg`
  instead of raw hex colors or hard-coded design values.
- Every interactive element and list item MUST have a dot-separated accessibility
  identifier, such as `accounts.row.everydayAccount`.

### 4. Security (Banking Baseline)

- Verify against OWASP MASVS v2.1.0 at the MAS-L2 profile using the
  [OWASP MAS checklists](https://mas.owasp.org/checklists/).
- Maintain the [MASVS control mapping](../../docs/security/masvs-mapping.md) by pull request.
  Update it in the same pull request as any change that affects a control's status. Mark
  controls `Deferred` in the mapping until their documented triggers fire, such as the
  introduction of real credentials, real networking, or real user data. Deviations MUST
  have a documented exception in the mapping approved by the tech lead.
- Store sensitive data only in Keychain, never in `UserDefaults` or `@AppStorage`. The
  repository MUST NOT contain secrets, keys, or credentials.
- Route all network and persistence I/O through auditable Core services. Logs MUST NOT
  contain sensitive data, including account numbers, balances, or tokens. Mock data MUST
  be obviously fictitious.

### 5. Accessibility

The app targets WCAG 2.2 AA. Screens MUST support Dynamic Type, give every interactive
element a VoiceOver label, provide tap targets of at least 44 by 44 points, and use design
tokens that meet WCAG 2.2 AA contrast requirements. Color MUST NOT be the only signal; for
example, a negative amount MUST also display a minus sign.

### 6. Testing Gate

- Every view model with non-trivial logic MUST ship with unit tests against mocked protocol
  services in the same change.
- Token-fidelity tests, snapshot tests, and XCUITests MUST pass before merge.
- For each new test type, demonstrate a failure under a known violation, then a pass once
  the expected behavior is restored.

### 7. Process and Workflow Conduct

- Specs and plans MUST be reviewed by pull request before implementation starts. This
  constitution binds every change, including small fixes that skip the full spec workflow.
- The specify, clarify, plan, tasks, checklist, and analyze steps MUST only create or edit
  Markdown artifacts, never code. Specs MUST NOT contain implementation details such as
  frameworks, file names, or type names; those belong in plans.
- During implementation, the feature's `spec.md`, `plan.md`, and `tasks.md` define intent.
  Tick each `tasks.md` checkbox as its task completes. If code and spec conflict, stop and
  ask rather than diverging silently.
- If skill guidance conflicts with this constitution, including the platform pin, this
  constitution takes precedence. Agents MUST stop and ask for resolution rather than
  violating a principle.

## Project Scope

MyBankApp is a public-facing retail banking iOS app built by a small team of three to four
developers working with agentic AI. The constitution applies to both human and agent
contributions.

## Compliance Review

Reviewers MUST verify every pull request against the applicable principles, including any
required test results and MASVS mapping changes, before merge. Changes that fail these
checks MUST NOT merge. Security deviations follow the exception procedure in Principle 4.

## Governance

This constitution takes precedence over project workflow and skill guidance. Amendments
MUST be made by pull request. The amendment pull request MUST document the proposed change,
its rationale, and any migration needed, and MUST be approved before merge.

Version the constitution using semantic versioning: MAJOR for backward-incompatible
governance changes or principle removals or redefinitions, MINOR for new principles or
sections or materially expanded guidance, and PATCH for clarifications and other
non-semantic edits. Preserve the original ratification date and update the last amended
date with each amendment.

**Version**: 1.0.0 | **Ratified**: 2026-12-31 | **Last Amended**: 2026-12-31
