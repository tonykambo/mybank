# Walking Skeleton Requirements Checklist: App Shell and Accounts

**Purpose**: Assess whether design fidelity, accessibility, and architecture requirements
are clear, complete, and measurable before implementation.
**Created**: 2026-12-31
**Feature**: [App Shell and Accounts](../spec.md)
**Audience**: Spec and plan PR reviewers; standard depth.
**Artifact review (2026-12-31)**: All 18 requirements checks satisfied. Architecture
enforcement remains to be demonstrated during implementation.

**Sources**: [Constitution](../../../.specify/memory/constitution.md), [plan](../plan.md),
[UI contract](../contracts/ui.md), [research](../research.md), [tasks](../tasks.md),
and [validation guide](../quickstart.md).

## Design Fidelity

- [x] CHK001 Are the authoritative Accounts frame (`132:9444`) and the visual details it governs explicitly identified, including layout, balance alignment, and tab artwork? [Clarity, Spec §FR-002/FR-005, UI Contract §Accounts and shell]
- [x] CHK002 Do the requirements distinguish the Figma layout from the spec's fixture content and record the approved greeting, combined balance, and exact tab icons? [Consistency, Spec §FR-002/FR-007, UI Contract §Accounts and shell]
- [x] CHK003 Do the requirements specify semantic tokens as the only source of view styling and explicitly exclude literal colours or hard-coded design values? [Completeness, Constitution §3, Plan §Implementation Sequence]
- [x] CHK004 Is the verified first-slice token subset distinguished from the full collection, with missing bindings or assets requiring a Figma decision rather than inferred defaults? [Dependency, Research §R3, Tasks T006]
- [x] CHK005 Is committing the generated `tokens.json` alongside the generated theme an explicit requirement, with the token scope and canonical location defined? [Completeness, Constitution §3, Plan §Implementation Sequence, Tasks T008, Quickstart §Automated Evidence]
- [x] CHK006 Do the acceptance requirements make a passing token-fidelity test mandatory, define the expected key and value coverage, and require evidence that contract drift is caught? [Measurability, Constitution §3/§6, Tasks T007–T009]

## Accessibility

- [x] CHK007 Are Dynamic Type requirements measurable at the largest supported text size, including reflow without losing required identifiers, balances, or transaction details? [Measurability, Spec §FR-009/SC-005, UI Contract §Accessibility and Automation]
- [x] CHK008 Are VoiceOver labels, meaningful reading order, and relevant states specified for tabs, account rows, and detail controls, including disclosure limits for the masked card digits? [Coverage, Spec §FR-007/FR-009, UI Contract §Accessibility and Automation]
- [x] CHK009 Is the minimum touch target defined as 44 by 44 points for all interactive controls, rather than only for the visible icon or label? [Clarity, Constitution §5, UI Contract §Accessibility and Automation]
- [x] CHK010 Are the leading plus sign for credits and positive balances, the minus sign for debits, and the unsigned zero case consistently specified across the relevant amount surfaces? [Consistency, Spec §FR-006, Spec §Edge Cases, UI Contract §Accessibility and Automation]
- [x] CHK011 Do the requirements define contrast and how credit and debit meaning is conveyed without colour, with an objective acceptance criterion for the latter? [Measurability, Constitution §5, Spec §SC-004, Research §R4]
- [x] CHK012 Is the dot-separated identifier convention specified for every interactive or listed element, with stable examples and a rule against using financial identifiers as identifier segments? [Coverage, Constitution §3, UI Contract §Accessibility and Automation]
- [x] CHK013 Are availability and announcement requirements defined for the disabled detail controls, while keeping them distinct from the actionable close control? [Coverage, UI Contract §Account details, UI Contract §Accessibility and Automation]

## Architecture

- [x] CHK014 Does the plan require both Core and DesignSystem as separate local packages, with Core limited to logging for this slice and DesignSystem owning shared design primitives? [Completeness, Constitution §2, Plan §Project Structure, Tasks T003–T005]
- [x] CHK015 Is the allowed dependency direction between app, features, Core, and DesignSystem documented, including the forbidden package dependencies and feature-to-feature imports? [Clarity, Constitution §2, Plan §Dependency Rules and Enforcement]
  **Resolved:** The [dependency table](../plan.md#dependency-rules-and-enforcement) names
  the allowed and forbidden dependencies for each consumer.
- [x] CHK016 Does the plan identify which forbidden dependencies must be rejected by the compiler and distinguish those from feature folders sharing a module, where a no-import rule alone is not compiler enforcement? [Coverage, Plan §Dependency Rules and Enforcement, Quickstart §Architecture Evidence, Tasks T005/T031]
  **Resolved:** The plan requires isolated negative and clean package builds, and a
  separate merge-blocking review for rules the shared app target cannot enforce.
- [x] CHK017 Is it explicit that the in-memory Accounts store and its data belong to Accounts, with neither shared storage nor promotion of account data in this slice? [Consistency, Constitution §2, Plan §Technical Context, Tasks T013/T020]
- [x] CHK018 Is `App/` named as the sole owner of concrete wiring, with protocol dependencies passed into Accounts and no second composition root implied? [Clarity, Constitution §2, Plan §Implementation Sequence, Tasks T016/T022/T028]

## Notes

- Mark an item complete only when the cited requirements answer it without relying on an
  implementation assumption. Record unresolved wording or conflicts alongside the item.
- This checklist assesses the written requirements; it does not certify Figma fidelity,
  test results, accessibility behaviour, or compiler enforcement in the app.
