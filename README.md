# VitaLink

VitaLink is a cross-platform health app built with **Flutter**. Patients can sign up, manage their medical records and find doctors, and doctors get their own dashboard. Authentication and data come from **Firebase**.

## Features

- **Patient app:** sign-up and login, a home tab, a medical records tab and a doctor directory.
- **Doctor app:** a separate login and dashboard.
- **Animated splash and welcome flow**, with a theme manager for light and dark mode.
- Runs on **Android, iOS, web, Windows, macOS and Linux** from one codebase.

## Tech stack

| Area | Tools |
|---|---|
| UI | Flutter, Dart |
| Backend services | Firebase (auth, data, hosting config in `firebase.json`) |
| Structure | `models/`, `providers/`, `screens/`, `widgets/`, `theme/` |

## Getting started

```bash
flutter pub get
flutter run            # pick a device or browser when prompted
```

You'll need your own Firebase project. Run `flutterfire configure` to generate `lib/firebase_options.dart` for it.

## Project layout

```
lib/
├── models/       data models (e.g. patient)
├── providers/    app-wide state, such as theme
├── screens/      patient and doctor screens
├── theme/        colours and typography
└── widgets/      reusable UI components
```
