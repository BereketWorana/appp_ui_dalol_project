---
inclusion: always
---

# Habesha Hospitality Flutter Frontend

Client-facing Flutter **frontend only** (no backend). Source of truth: HTML mockups in the project (and `habesha_ui_mockups/` when present). Translate mockups faithfully — do not invent layouts.

## Stack (locked)

- Flutter null-safe, **Riverpod**, **go_router**, **google_fonts** (Fraunces + Inter), **phosphoricons_flutter**
- Themes via centralized `AppTheme` / `ColorScheme` (light + dark) — no hardcoded colors in widgets
- Mock data behind **Repository interfaces** (in-memory impls); swap-ready for API later
- Localization scaffolding: `en.arb` + `am.arb` from day one; all user-facing strings via l10n
- Undesigned SRS screens (checkout, payments, wallet, reviews, messaging, ads, analytics, moderation, settings): **wait for mockups** — flag, do not invent

## Design system

- Colors: bg `#0a0a0a` / warm cream light; accent `#E3A93F`; cream `#F4EEE0`; dark text `#1c1710`; success `#6FC29B`; error `#E08361`
- Liquid glass: reusable `GlassContainer` (`BackdropFilter` ~20px blur)
- Pills radius 100; cards 18–26; circular avatars; subtle tap scale / fades
- Prices in **ETB**; reuse mock entities (Lucy Hotel Lalibela, Ben Abeba, Roha Cliff Resort, etc.)

## Architecture folders

`lib/theme/`, `lib/widgets/`, `lib/screens/<module>/`, `lib/models/`, `lib/repositories/`, `lib/router/`

## Onboarding navigation

After phone OTP + role selection → **Discover / Video Feed**. Do **not** force KYC, business profile, or creator payout. Trigger those contextually (first Publish Listing / Withdraw / boost).

## Business logic to encode (not visual-only)

- OTP: 3 wrong → 60s lockout, then resend
- Order status enum: `PENDING → CONFIRMED → READY → COMPLETED`
- Hotel cancellation + commission as per-listing / SRS rules; review weighting as pure Dart fn when reviews exist
- Guest checkout allowed; invoice/receipt fields include VAT + TIN when those UIs exist

## Delivery process

- Build **one screen at a time** in numbered order (01→22); wait for user confirm before next
- No lorem/placeholders; interactive controls must work; safe-area bottom padding; `flutter analyze` clean
- Missing mockups (e.g. 11, 12, 22): flag — do not freestyle
