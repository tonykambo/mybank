# MyBankApp

MyBankApp is a worked example of **spec-driven development with [GitHub Spec Kit](https://github.com/github/spec-kit)**. Follow the first feature, App Shell and Accounts, from requirements and Figma design through implementation, tests, and a convergence pass that records what still needs to be done.

## Follow the Accounts feature

| Artifact | What it tells you |
| --- | --- |
| [Feature spec](specs/001-app-shell-accounts/spec.md) | What users should be able to do: stories, acceptance scenarios, requirements, and success criteria. |
| [Implementation plan](specs/001-app-shell-accounts/plan.md) | How the slice is built: SwiftUI architecture, package boundaries, design constraints, and test strategy. |
| [Research](specs/001-app-shell-accounts/research.md) | Why the plan chose its approach to offline data, Figma tokens, accessibility, and testing. |
| [Data model](specs/001-app-shell-accounts/data-model.md) | The account and transaction fixtures, signed AUD amounts, masking rules, and read boundary. |
| [UI contract](specs/001-app-shell-accounts/contracts/ui.md) | Figma references, screen behaviour, accessibility identifiers, and approved demo substitutions. |
| [Requirements checklist](specs/001-app-shell-accounts/checklists/requirements.md) and [walking-skeleton checklist](specs/001-app-shell-accounts/checklists/walking-skeleton.md) | The checks used to review the spec, design fidelity, accessibility, and architecture. |
| [Tasks](specs/001-app-shell-accounts/tasks.md) and [convergence findings turned into tasks](specs/001-app-shell-accounts/tasks.md#phase-7-convergence) | The implementation sequence and the follow-up work identified by comparing the built feature with its spec and plan. |
| [Validation guide](specs/001-app-shell-accounts/quickstart.md) | How to run the test suite, verify architectural boundaries, and complete manual acceptance. |

## Inside `.specify/`

[`.specify/`](.specify/) holds the **project-wide rules and Spec Kit tooling**. The resulting feature artifacts live separately in [`specs/`](specs/), so readers can distinguish reusable templates from what the Accounts feature actually requires.

| Path | Artifacts and purpose |
| --- | --- |
| [`memory/`](.specify/memory/) | [Constitution](.specify/memory/constitution.md): binding engineering rules. [Product vision](.specify/memory/product-vision.md): roadmap and context, not a feature spec. [Constitution template metadata](.specify/memory/.constitution-template.json): source and checksum for the template. |
| [`templates/`](.specify/templates/) | Starting points for the [constitution](.specify/templates/constitution-template.md), [feature spec](.specify/templates/spec-template.md), [plan](.specify/templates/plan-template.md), [tasks](.specify/templates/tasks-template.md), and [checklist](.specify/templates/checklist-template.md). |
| [`workflows/`](.specify/workflows/) | [Full SDD Cycle](.specify/workflows/speckit/workflow.yml): specify, review, plan, review, generate tasks, then implement. The [workflow registry](.specify/workflows/workflow-registry.json) lists the installed workflow. |
| [`scripts/bash/`](.specify/scripts/bash/) | Helpers to [create a feature](.specify/scripts/bash/create-new-feature.sh), [prepare a plan](.specify/scripts/bash/setup-plan.sh), [prepare tasks](.specify/scripts/bash/setup-tasks.sh), and [check prerequisites](.specify/scripts/bash/check-prerequisites.sh), backed by [shared shell functions](.specify/scripts/bash/common.sh). |
| [`integrations/`](.specify/integrations/) | The [Copilot manifest](.specify/integrations/copilot.manifest.json) and [Spec Kit manifest](.specify/integrations/speckit.manifest.json) record integration and tooling metadata. |
| [Initialization options](.specify/init-options.json) and [integration settings](.specify/integration.json) | Record how Spec Kit was initialized and which agent integration is configured. |
| [Local-state ignore rules](.specify/.gitignore) | Keep per-checkout files out of GitHub, including `feature.json`, the active-feature pointer. |

The [constitution input](docs/sdd-inputs/constitution-input.md) and [Accounts planning input](docs/sdd-inputs/plan-input-001-app-shell.md) show what was supplied before generating the artifacts. The [MASVS mapping](docs/security/masvs-mapping.md) records which security controls apply to this demo.

## What you can try

The SwiftUI app runs offline using fictitious, in-memory data. It has no backend, sign-in, persistent storage, or real banking activity.

- **Accounts:** Browse three sample accounts and their combined balance. Amounts use signed AUD formatting, and the sample credit card number is partially masked.
- **Account details:** Open an account to see its available balance and dated transactions. Pay, Transfer, and Details are visible but disabled.
- **App shell:** Switch between Accounts and the Payments, Insights, and Messages placeholders.

| Accounts | Everyday Account detail |
| --- | --- |
| <img src="mybankTests/__Snapshots__/AccountsListSnapshotTests/testAccountsOverview.1.png" alt="Accounts list showing three demo accounts and their combined balance" width="260"> | <img src="mybankTests/__Snapshots__/AccountDetailSnapshotTests/testEverydayDetail.1.png" alt="Everyday Account balance, disabled actions, and dated transactions" width="260"> |

These are test snapshots of the screen content; they omit the app tab bar and iOS status bar.

## Run locally

Use macOS with **Xcode 27.3** and the **iOS 27.3 simulator runtime** to reproduce the tested setup. The deployment target is **iOS 27.0**.

```sh
git clone https://github.com/tonykambo/mybank.git
cd mybank
open mybank.xcodeproj
```

In Xcode, select the shared `mybank` scheme and an iPhone simulator, then choose **Product > Run**. No API keys, backend, or Figma connection are needed to run the app. A fresh checkout needs internet access to resolve test dependencies.

## Run the tests

Use an **iPhone 18 Pro** simulator on **iOS 27.3** for consistent snapshot comparisons:

```sh
xcodebuild test -project mybank.xcodeproj -scheme mybank \
  -destination 'platform=iOS Simulator,name=iPhone 18 Pro,OS=27.3' \
  -parallel-testing-enabled NO
```

The shared scheme runs Accounts unit tests, DesignSystem token-fidelity tests, screen snapshots, and UI navigation tests. See the [validation guide](specs/001-app-shell-accounts/quickstart.md) for additional checks and remaining manual acceptance work.

## Source layout

| Path | Responsibility |
| --- | --- |
| [`mybank/App/`](mybank/App/) | App entry point, tab navigation, and dependency wiring |
| [`mybank/Features/Accounts/`](mybank/Features/Accounts/) | Accounts views, view model, routing, and in-memory fixtures |
| [`Packages/Core/`](Packages/Core/) | Shared lifecycle logging |
| [`Packages/DesignSystem/`](Packages/DesignSystem/) | Figma-derived semantic tokens, theme generation, and fidelity tests |
| [`mybankTests/`](mybankTests/) and [`mybankUITests/`](mybankUITests/) | App unit, snapshot, and UI tests |
