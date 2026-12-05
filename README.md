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

## Layout

- `lib/calculator_engine.dart` – calculator logic (no UI)
- `lib/main.dart` – the app UI
- `test/` – unit tests for the engine and a widget test for the UI
