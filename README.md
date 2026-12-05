# Calculator

A small calculator app built with Flutter.

Features: + − × ÷, decimals, percent, sign toggle, backspace, clear, and a
divide-by-zero error state. Operations run left to right like a pocket
calculator.

The repo also has `Calculator.html`, a separate standalone web calculator
that you can open directly in a browser.

## Getting started

This repo has the Dart source only. Generate the platform folders once
(android, ios, web, windows…), then run:

```sh
flutter create . --project-name calculator
flutter pub get
flutter run
```

## Tests

```sh
flutter test
```

## Android APK builds

Every pull request into `main`, and every push or merge into `main`, runs the **Build APK** GitHub Actions
workflow (`.github/workflows/build-apk.yml`). It analyzes and tests the
code, then builds a release APK. Download it from the workflow run's
**Artifacts** section on the Actions tab. You can also start it by hand
with **Run workflow**.

The APK is signed with a debug key, so it is fine for testing but not for
the Play Store.

## Layout

- `lib/calculator_engine.dart` – calculator logic (no UI)
- `lib/main.dart` – the app UI
- `test/` – unit tests for the engine and a widget test for the UI
