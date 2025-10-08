# counterapp

A minimal Flutter counter application using `bloc`/`flutter_bloc` (Cubit) and a simple clean-ish folder structure.

## Project Structure
```
lib/
  core/
    theme/
      app_theme.dart
      button_styles.dart
      text_styles.dart
  features/
    counter/
      presentation/
        cubit/
          counter_cubit.dart
        pages/
          counter_page.dart
        widgets/
          custom_floating_action_button.dart
  main.dart
```

## Getting Started
1. Ensure you have Flutter installed and on your PATH.
2. Run dependency fetch:
```
flutter pub get
```
3. Run the app:
```
flutter run -d chrome # or an attached device / emulator (android / ios)
```

## State Management
Uses a simple `CounterCubit` extending `Cubit<int>` for increment / decrement / reset logic.

## Theming
Material 3 with a custom primary color and centralized text & button styles.

## Git Setup (Quick Reference)
```
git init
git add .
git commit -m "feat: initial counterapp project"
git branch -M main
git remote add origin https://github.com/<your-username>/counterapp.git
git push -u origin main
```

---
Feel free to extend this structure with domain/data layers as the app grows.
