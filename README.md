# Campus Companion 📚

A Flutter mobile app to help college students manage their campus life: timetable, notes, events, campus map, and profile.

## Run

```bash
flutter pub get
flutter run
```

Login with **any** email and password (dummy auth) — or sign up.

## Folder structure

```
lib/
  main.dart
  screens/
  widgets/
  models/
  services/
  utils/
```

## Features
- Login & Signup with form validation (dummy auth)
- Dashboard with grid + bottom navigation
- Weekly Timetable
- Notes (add / delete, kept in memory via Provider)
- Events (cards)
- Campus Map (placeholder + tap-to-add markers)
- Profile (view + edit)

State management: **Provider**.
