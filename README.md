# Habesha Hospitality

Flutter frontend for Habesha Hospitality — Ethiopian travel & hospitality super-app.

## Stack

- Flutter (Android + iOS), Riverpod, go_router, google_fonts, phosphoricons_flutter
- Light + dark themes via centralized `AppTheme`
- Localization scaffolding: English + Amharic (`.arb`)

## Run

```bash
flutter pub get
flutter run
```

## Structure

- `lib/theme/` — colors, typography, radii, spacing, ThemeData
- `lib/widgets/` — GlassContainer, HabeshaMark, shared motion
- `lib/screens/<module>/` — screens by SRS module
- `lib/models/`, `lib/repositories/` — domain + swap-ready data layer
- `lib/router/` — go_router
- `habesha_ui_mockups/` — HTML source of truth
