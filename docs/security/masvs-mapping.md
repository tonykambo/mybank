# MyBankApp — OWASP MASVS Control Mapping

**Baseline:** OWASP MASVS v2.1.0, verified at the MAS-L2 profile using the [OWASP MAS checklists](https://mas.owasp.org/checklists/).
**Authority:** Constitution, Principle 4. This document is the elaboration the constitution points to; it is maintained by pull request, like code.
**Status values:** `Active` (enforced now), `Deferred` (trigger not yet fired — see the trigger column; deferral is recorded here, never silent), `N/A` (not applicable, with rationale).

> MyBankApp is a demonstration app: all data is mock and in-memory, there is no backend, no authentication and no real user data. That makes several control groups legitimately Deferred — the point of this document is that each deferral is a recorded decision with a trigger, so nothing is skipped by accident. Per-feature verification is scoped through the `speckit-checklist` step: each feature's checklist pulls items only from the control groups that feature touches.

| Control group | Status | How it is satisfied / trigger |
|---|---|---|
| **MASVS-STORAGE** (sensitive data at rest) | Active | Constitution P4: sensitive data in Keychain only, never UserDefaults/@AppStorage; all persistence through auditable Core services; mock data obviously fictitious. Checklist items on any feature that stores data. |
| **MASVS-CRYPTO** (cryptography) | Deferred | Trigger: first feature performing real cryptography. House rule meanwhile: no hand-rolled crypto ever — Apple CryptoKit / platform APIs only. |
| **MASVS-AUTH** (authentication & session) | Deferred | Trigger: the Authentication slice (product vision, "Later"). Will cover biometric unlock, session handling, credential storage via Keychain services in Core. |
| **MASVS-NETWORK** (data in transit) | Deferred | Trigger: first real backend (replacing in-memory stores). Architecture is pre-positioned: all network I/O already flows through Core service protocols — a single enforcement point for TLS policy and certificate pinning when networking lands. |
| **MASVS-PLATFORM** (platform interaction & IPC) | Active (partial) | Constitution P4: no sensitive data in logs. No app extensions, custom URL schemes or IPC surface yet; checklist items added when any is introduced. |
| **MASVS-CODE** (code quality & build) | Active | Swift strict concurrency; constitution P6 testing gate (unit, token-fidelity, snapshot, XCUI, red-then-green proofs); dependencies limited and pinned via SPM. SAST / dependency & secrets scanning staged for CI setup. |
| **MASVS-RESILIENCE** (tampering & reversing) | Deferred | Trigger: real banking engagement / production distribution. Anti-tampering, jailbreak detection and obfuscation are production-hardening concerns, meaningless for an open demo repo. |
| **MASVS-PRIVACY** (user privacy) | Deferred | Trigger: first real user data. Australian Privacy Principles (APPs) assessment and data-retention rules adopted at that point; no personal information exists in the app today. |

## Exceptions

None recorded. A deviation from an Active control requires a documented exception here, approved by the tech lead, with rationale and review date.

## Review cadence

Re-review this mapping whenever a Deferred trigger fires, at each MASVS version adoption (a constitutional amendment — the baseline version is pinned in Principle 4), and as part of the converge/audit cadence.
