# UI Contract: App Shell and Accounts

This slice exposes a UI only, not a network or storage API. The [spec](../spec.md) owns
required data and journeys; Figma owns layout and visual roles. Do not copy fixture
content from the artwork. The spec records the approved fictitious greeting, derived
combined balance, and visible but disabled detail actions. The design decision to use
exact Figma tab icons instead of SF Symbols still applies.

For the demo, Figma cannot be edited to bind the remaining literal values. Use only
the bound Semantic subset for custom styling: reuse bound heading typography for the
display balance, bound spacing for padding and gaps, and secondary text on a surface
for the visibly disabled controls. Native control sizing is used where appropriate.
Use system typography at the bound sizes and weights if the Inter font is unavailable.
These are documented visual approximations, not new token values or claims of
pixel-exact parity.

| Surface | Design source | Contract |
|---|---|---|
| Accounts and shell | Accounts `132:9444`; tab component `91:975` | Use the Figma header and stacked row treatment. Keep the approved fictitious greeting and computed aggregate. Show the spec's account order, names, balances and identifiers rather than the frame's examples. Use the exact wallet, credit-card, lightbulb and message-circle artwork for Accounts, Payments, Insights and Messages respectively. Tab labels, selection and actions must remain accessible. |
| Account details | `Everday Account view` `132:9452`; toolbar `132:9454`, header `132:9455`, transaction group examples `132:9457` and `132:9464` | Present a dismissible sheet based on the frame. Use the selected account's name as title and its available balance beneath it, not contradictory frame labels or sample values. Keep the three designed controls disabled and visibly/verbally unavailable with no navigation, callbacks, or effects. Use date group headings for the transaction date and show merchant or description and signed amount on each row. Group headings use fixed sample dates formatted for Australian English, rather than unstable relative labels. Show “No recent transactions” for an empty history. |
| Payments, Insights, Messages | Tab labels from `91:975` | Each is a static titled destination with “Not yet available” and no feature actions. If a placeholder frame exists, use its design; do not infer a future feature screen from the spec. One tab selection returns to Accounts list. |

## Accessibility and Automation

| Surface | Identifier contract and expected semantics |
|---|---|
| Navigation | `shell.tab.accounts`, `shell.tab.payments`, `shell.tab.insights`, `shell.tab.messages`; announce each tab name and selected state. |
| Accounts rows | `accounts.row.everydayAccount`, `accounts.row.netsaverSavings`, `accounts.row.creditCard`; each row is selectable, with a coherent reading of account name, display-safe identifier and signed balance. |
| Detail and transaction rows | `accounts.detail.title`, `accounts.detail.availableBalance`, `accounts.detail.close`, `accounts.detail.action.pay`, `accounts.detail.action.transfer`, `accounts.detail.action.details`, `accounts.transaction.<stableID>`; list elements use opaque IDs, not account or card digits. The close button is labelled and actionable. Action controls are disabled. Direct VoiceOver focus on any transaction announces its date, merchant or description, and signed amount without first focusing the visual date heading. |
| Placeholder state | `shell.placeholder.<tab>` identifies the unavailable state. There is no action to initiate the unavailable feature. |

Keep interactive targets at least 44 by 44 points. Let text and rows wrap or reflow at
accessibility sizes without clipping required information; keep amount alignment in the
default layout. Use design-bound semantic colours; a sign must still be distinct
without colour. VoiceOver must not announce hidden card digits. Prefer native SwiftUI
accessibility semantics and OS-provided status indicators; the Figma app chrome is not
a static image to embed. Bundle approved icon assets locally, using semantic tints for
app controls and decorative category or sign graphics where appropriate.
