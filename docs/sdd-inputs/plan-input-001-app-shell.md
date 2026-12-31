# Plan Input — 001 App Shell & Accounts (walking skeleton)

Tech context for the first plan. The constitution and the swift-app-architecture skill carry the binding rules (platform pin, architecture, packages, promotion rule, token pipeline, testing gates) — the plan step reads the spec and constitution automatically. This file adds only the one-time bootstrap decisions for standing the project up; from the second feature onward, no file like this is needed.

- Consult .specify/memory/product-vision.md for direction (e.g. a real backend comes later — keep services behind protocols, but do not design for it now).
- Create the local SPM packages now: Packages/DesignSystem and Packages/Core. Core starts with logging only — per the promotion rule, nothing else moves there until a second feature needs it.
- Design-token pipeline bootstrap (first run only): generate Theme.swift in DesignSystem from the Figma Semantic variables — colour tokens as a SwiftUI Color extension (e.g. background/base → Color.backgroundBase), spacing and radius numbers as CGFloat constants (Spacing.md, Radius.lg). Emit tokens.json into the repo as the design–code contract, with a token-fidelity XCTest asserting Theme.swift matches it, proven red-then-green.
- Accounts data stays feature-local behind an AccountsService protocol with an in-memory mock implementation — do NOT put the store in Core yet; that promotion happens when a second feature needs it.
- App/ composition root owns the TabView shell and all concrete wiring; placeholder views for the other three tabs, SF Symbols for tab icons.
- Test stack: unit tests for AccountsViewModel against the mocked service; swift-snapshot-testing with references for the Accounts and detail screens; one XCUITest smoke test tapping list → detail.
- The Accounts frame is selected in Figma — read the design and tokens from it per the Design source rules in AGENTS.md.
