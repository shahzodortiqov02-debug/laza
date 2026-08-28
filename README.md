# Laza Dark UI - Flutter App

A Flutter implementation of the **Laza Dark** fashion app UI, featuring 4 screens:

## Screens

| Screen | Route | Description |
|--------|-------|-------------|
| **UI01 - Splash** | `/` | Animated logo fade-in, auto-navigates after 2s |
| **UI02 - Onboarding** | `/onboarding` | Fashion image with Men/Women category picker |
| **UI03 - Get Started** | `/get-started` | Social login (Facebook, Twitter, Google) + Create Account |
| **UI14 - Sign Up** | `/signup` | Form with username, password strength, email, remember me toggle |

## Design Tokens

- **Background:** `#1A1F2E` (deep navy dark)
- **Card/Surface:** `#1E2336`
- **Accent (Purple):** `#9B6FE5`
- **Success/Check:** `#4CD964`
- **Facebook Blue:** `#4267B2`
- **Twitter Blue:** `#1DA1F2`
- **Google Red:** `#DB4437`

## Getting Started

### Prerequisites
- Flutter SDK ≥ 3.0.0
- Dart SDK ≥ 3.0.0

### Run

```bash
flutter pub get
flutter run
```

### Build APK

```bash
flutter build apk --release
```

## Project Structure

```
lib/
├── main.dart                    # App entry point & routing
└── screens/
    ├── splash_screen.dart       # UI01 - Splash
    ├── onboarding_screen.dart   # UI02 - Onboarding
    ├── get_started_screen.dart  # UI03 - Get Started
    └── signup_screen.dart       # UI14 - Sign Up
```

## Notes

- The fashion model image in UI02 uses a placeholder. Replace the `Container` in `onboarding_screen.dart` with a real `Image.asset()` once you add your model photo to `assets/`.
- All screens use named routes for clean navigation.
- The password strength indicator is computed live from the field value.
