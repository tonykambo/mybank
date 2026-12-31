# MyBankApp — Product Vision

A simple, trustworthy retail banking app for everyday customers: see your money,
move your money, understand your money. Blue-accented, calm, accessible.

## Release slices (intended order — one line each, details live in specs)
1. App shell + Accounts — tab navigation; view accounts and their transactions   ← Spec 001
2. Payments — transfer between own accounts; pay a saved payee (mock data)       ← Spec 002
3. Insights — spending summaries and simple category breakdowns
4. Messages — secure-message inbox (read-only first)

## Later / not yet scheduled
- Authentication (biometric unlock, session handling)
- Real backend (replace in-memory stores; OpenAPI contract; OAuth)
- Payee management (create/edit, BSB validation)
- Scheduled & recurring payments
- Push notifications
- Dark mode (semantic token layer is ready for it)

## Non-goals for now
Real money movement, multi-currency, joint accounts, onboarding/KYC.

## Platform
iOS-first (iOS 27, SwiftUI). Design system lives in Figma; tokens are the contract.