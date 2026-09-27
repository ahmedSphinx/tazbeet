# تظبيت (Tazbeet)

A comprehensive Flutter productivity app with task management, mood tracking, Pomodoro timer, and smart reminders. Supports Arabic, English, French, and Spanish.

## Features

- **Task management** — create, edit, prioritize, and organize tasks with categories, subtasks, and repeat rules
- **Mood tracking** — log daily mood with history and trends
- **Pomodoro timer** — focus sessions with ambient sound support
- **Smart notifications** — scheduled, recurring, and reminder notifications
- **Calendar view** — visualize tasks on a calendar
- **Data sync** — Firebase-backed cloud sync with offline support via Hive
- **Localization** — Arabic (RTL), English, French, Spanish
- **Themes** — light and dark mode with customizable colors

## Getting Started

### Prerequisites

- Flutter SDK ≥ 3.8.1 (Dart ≥ 3.8.1)
- Android SDK (minSdk 23, compileSdk 36)
- Xcode 15+ for iOS builds
- A Firebase project (required for auth, Firestore, and storage)

### Firebase Setup

This repository does not include Firebase credentials. You must provide your own:

1. Create a project at [console.firebase.google.com](https://console.firebase.google.com)
2. Enable **Authentication** (Email/Password, Google, Apple)
3. Enable **Cloud Firestore** and **Firebase Storage**
4. Install the FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```
5. Configure Firebase for this project:
   ```bash
   flutterfire configure
   ```
6. Place `google-services.json` in `android/app/` (see `android/app/google-services.json.example`)
7. Place `GoogleService-Info.plist` in `ios/Runner/` (see `ios/Runner/GoogleService-Info.plist.example`)

See [docs/OSS_READINESS.md](docs/OSS_READINESS.md) for the full contributor setup guide.

### Build

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --debug
```

Release builds require `android/key.properties` (see `android/key.properties.example`).

## Architecture

The app uses **BLoC** for state management, **Hive** for local storage, and **Firebase** (Firestore + Auth + Storage) for cloud sync.

```
lib/
├── blocs/          # BLoC state management (auth, task, category, mood, notification, user)
├── models/         # Data models with Hive adapters
├── repositories/   # Data access layer (Firestore + Hive)
├── services/       # Business logic (auth, notifications, sync, Pomodoro, etc.)
├── ui/
│   ├── screens/    # Full-page screens
│   ├── widgets/    # Reusable UI components
│   ├── themes/     # App themes and design system
│   └── design_system/ # Design tokens (colors, spacing, typography)
└── l10n/           # Localization (AR, EN, FR, ES)
```

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) and [AGENTS.md](AGENTS.md).

## Security

See [SECURITY.md](SECURITY.md) to report vulnerabilities.

## License

[MIT](LICENSE)
