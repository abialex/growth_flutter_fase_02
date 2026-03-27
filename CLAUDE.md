# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Flutter Version

This project uses Flutter **3.35.7** managed via FVM. Always prefix Flutter/Dart commands with `fvm`:

```bash
fvm flutter <command>
fvm dart <command>
```

## Common Commands

```bash
# Get dependencies
fvm flutter pub get

# Run the app
fvm flutter run

# Run on a specific device
fvm flutter run -d <device-id>

# Build
fvm flutter build apk           # Android APK
fvm flutter build ios           # iOS
fvm flutter build web           # Web

# Analyze (lint)
fvm flutter analyze

# Format code
fvm dart format lib/ test/

# Run all tests
fvm flutter test

# Run a single test file
fvm flutter test test/widget_test.dart

# Run a single test by name
fvm flutter test --name "Counter increments"
```

## Architecture

This is a fresh Flutter project — `lib/main.dart` is the sole entry point. The app uses:

- **Material Design** (`uses-material-design: true`)
- **Dart SDK** `^3.9.2`
- Linting via `flutter_lints ^5.0.0` with rules defined in `analysis_options.yaml`

As the project grows, structure `lib/` with feature-based or layer-based folders (e.g., `features/`, `core/`, `shared/`).
