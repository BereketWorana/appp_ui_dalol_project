# Screenshots for PR demo

Place your device/simulator screenshots in this directory using the filenames below. After you add the images to the branch I will commit them into the PR and finalize the demo.

Recommended filenames (light and dark):

- discover_light.png
- discover_dark.png
- search_autocomplete_light.png
- search_autocomplete_dark.png
- search_results_light.png
- search_results_dark.png
- hotel_detail_light.png
- hotel_detail_dark.png

How to run the app locally (quick):

1. Fetch the repo and switch to the feature branch:

```bash
# clone if you don't have the repo locally
git clone https://github.com/BereketWorana/appp_ui_dalol_project.git
cd appp_ui_dalol_project

# fetch and checkout the feature branch
git fetch origin feature/2hr-ui-sprint
git checkout feature/2hr-ui-sprint
```

2. Get packages and run on a connected device or emulator/simulator:

```bash
flutter pub get
flutter run -d <device-id>
```

3. Capture screenshots (examples):

- Using Flutter (recommended):

```bash
# capture a screenshot while the app is running
flutter screenshot -o ./screenshots/discover_light.png
```

- Android (ADB):

```bash
adb exec-out screencap -p > ./screenshots/discover_light.png
```

- iOS Simulator:

```bash
xcrun simctl io booted screenshot ./screenshots/discover_light.png
```

4. Repeat for each screen and for dark mode (toggle theme in the device or app).

When you add the screenshots to the `screenshots/` directory on the same branch (feature/2hr-ui-sprint), either push them or upload them via GitHub, then tell me and I will add them into the PR and finalize the demo. If you'd like, I can add placeholders for any missing images.

Notes:
- The implemented UI in this branch includes:
  - `lib/screens/discovery/search_autocomplete_screen.dart`
  - `lib/screens/discovery/search_results_screen.dart`
  - Router updates to support `/discover?query=...`, `/search`, and `/hotel/:id`
  - These are on branch `feature/2hr-ui-sprint`.

If you want me to open the PR automatically after you upload screenshots, say so and I will do that.