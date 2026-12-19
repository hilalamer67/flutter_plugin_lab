# Lab: Explore Plugins in Flutter

**Student:** Hilal Adam — course "AI-Based Mobile Apps", Kinneret College

A Flutter app that uses two plugins from [pub.dev](https://pub.dev):

1. **[url_launcher](https://pub.dev/packages/url_launcher)** — the **Open Flutter Website** button opens
   https://flutter.dev with the current API `launchUrl(Uri.parse(url))`.
   *Challenge 2:* if the URL cannot be opened, the app shows a SnackBar
   **"Could not open the website"** instead of throwing. Turn on **Simulate failure** to try it.
2. **[shared_preferences](https://pub.dev/packages/shared_preferences)** — type in **Enter some text**,
   press **Save Data** (`prefs.setString('myKey', text)`), then **Load Data**
   (`prefs.getString('myKey') ?? 'No Data'`). The label shows **Stored Value: …**.
   The value stays after the app is restarted.

Both parts are on one screen (`lib/main.dart`). The storage part is a `StatefulWidget` that uses `setState()`.

## How to run

```bash
flutter pub get
flutter run          # Android emulator/phone, or: flutter run -d chrome
flutter analyze
flutter test
```

## Screenshots (Android emulator)

| Main screen | Save + Load | After restart + Load | Open fails → SnackBar |
|---|---|---|---|
| ![](screenshots/1_main_screen.png) | ![](screenshots/2_save_and_load.png) | ![](screenshots/3_after_restart_load.png) | ![](screenshots/4_snackbar_on_failure.png) |
