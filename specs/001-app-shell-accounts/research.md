# Research: App Shell and Accounts

## R1. Toolchain and project format

**Decision**: Use the existing `mybank.xcodeproj/project.xcproj` and `mybank` scheme.
Set the 27.0 deployment floor and Swift 6 language mode with strict concurrency for owned
targets and packages. Preserve explicit `@MainActor` on the view model and router; make
immutable domain values nonisolated/`Sendable` where required by target isolation settings.

**Rationale**: Xcode 27.3, the iOS 27.3 SDK and Swift 6.4.4 are installed. The starter
project loads in that Xcode but defaults to Swift 5 mode and deployment 27.3. A compiler
version is not a language mode or deployment floor.

**Alternatives considered**: Regenerating a project or converting it to `project.pbxproj`
would add no release value; retaining 27.3 as minimum would narrow the pinned platform.

## R2. Feature seam and immutable fixtures

**Decision**: Feature-local synchronous read protocol with a deterministic in-memory
implementation, integer AUD minor units, explicit `en_AU` currency rendering, and
date-only transaction values. Use a stable fixture sequence to break same-date ties.

**Rationale**: There is no I/O or mutation, so first paint needs no asynchronous loading
state. The protocol isolates fixture choice and supports tests without predesigning a
remote backend. Signed integer amounts avoid binary rounding; date-only grouping avoids
day shifts and nondeterministic snapshots.

**Alternatives considered**: An async network-shaped adapter, persistent mock repository,
global service locator, or `Double` currency representation adds complexity or risk
without serving this slice.

## R3. Figma source and first token export

**Decision**: Capture Accounts `132:9444` and Account Detail `132:9452` via the desktop
MCP server. The detail response exceeded the inline limit; use its node map and screenshot.
Use the union of verified in-scope bindings from both selections for the first export.
`_TokenSheet` was unavailable; this is a subset, not a full collection read. Obtain any
additional required binding or asset from Figma before the related implementation work.

**Rationale**: Screen selections only disclose bound values. The recorded bindings include
`background/base`, `surface/default`, `text/primary`, `text/secondary`, `text/brand`,
`interactive/primary/default`, `icons/secondary`, `icons/success`, `icons/error`,
`background/brand`, `spacing/12`, `spacing/24`, `radius/12`, and type styles. Filter out
unrelated device chrome and library-only variables. Don't promote unbound numeric
fallbacks from generated reference code to semantic tokens. Resolve display typography
and disabled-action styling in Figma if they lack verified bindings.

**Alternatives considered**: Scraping rendered values, assuming the selection is complete,
or using approximate SF Symbols would break the source-of-truth boundary or the approved
icon choice. Figma [documents the desktop tools](https://developers.figma.com/docs/figma-mcp-server/tools-and-prompts/).

## R4. Accessible amounts and disabled controls

**Decision**: Keep amount text in `text/primary`; use semantic success/error on the sign
graphic and convey the sign explicitly in the accessibility value. Use the designed
layout but scale/reflow content and preserve system navigation and accessibility semantics.

**Rationale**: Verified sRGB contrast on white: primary text 17.11:1, success 3.40:1,
error 3.97:1. The latter two suit sign graphics at 3:1, not normal-size amount text at
4.5:1. Selected tab text `interactive/primary/default` is 4.88:1 on white but 4.36:1 on
the base background; preserve the design's `surface/default` tab background and validate
the actual rendering. The approved inert detail controls must never become actionable.

**Alternatives considered**: Colouring the entire amount to match the sign, dropping the
sign, or giving disabled actions no announced state would compromise accessibility or
misrepresent the available functionality.

## R5. Deterministic snapshot and red-then-green gates

**Decision**: Pin [SnapshotTesting 1.19.7](https://github.com/pointfreeco/swift-snapshot-testing/releases/tag/1.19.7)
to `mybankTests` only. Render fixed list and detail states under a pinned Xcode 27.3
simulator/runtime and controlled appearance, locale, text size, fixture dates and device
dimensions. Use main-actor XCTest and explicit non-recording assertions in normal runs.

**Rationale**: The [tagged manifest](https://github.com/pointfreeco/swift-snapshot-testing/blob/1.19.7/Package.swift)
supports Swift tools 6 and an earlier iOS floor. Compatibility with Xcode 27 must still be
proved by resolving and compiling it in the implementation phase. Reviewed references
and a real mismatch are better evidence than a test failing solely because a file was
missing. Keep runtime app dependencies limited to the two local packages and system
frameworks.

**Alternatives considered**: Unpinned baselines, automatic recording on CI, putting the
test library in the app target, or relying on screenshots alone would make validation
less repeatable or leave behaviour untested.
