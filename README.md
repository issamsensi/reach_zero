# Reach Zero

A minimal Flutter app: tap to count down from 100,000,000 toward zero. Deep-space background with animated stars and connecting lines, persistent counter, and optional water-drop sound.

## Features

- **Space background**: Dark bluish-purple gradient, soft stars, thin lines between nearby stars (< 100 px), gentle motion. 16:9 cinematic viewport.
- **Counter**: Starts at 100,000,000; one tap = -1. Stored with SharedPreferences across restarts.
- **Main button**: Circular, bottom-centered, light grey (#EAEAEA), subtle press-down and optional down-arrow icon.
- **Sound**: Short water-drop WAV on each tap (low volume). App runs without the asset if missing.

## Setup

1. **Dependencies**

   ```bash
   flutter pub get
   ```

2. **Water-drop sound (optional)**

   Place a short WAV file at:

   ```text
   assets/sounds/water_drop.wav
   ```

   Suggested: 200–300 ms, low volume. See `assets/sounds/README.md`. If the file is absent, tap sound is skipped.

3. **Run**

   ```bash
   flutter run
   ```

## Project structure

- `lib/main.dart` – App entry, theme, orientation.
- `lib/screens/home_screen.dart` – Single screen: background, count, button.
- `lib/src/models/star.dart` – Star model and drift animation.
- `lib/src/painters/space_painter.dart` – CustomPainter for gradient, nebulae, lines, stars.
- `lib/src/widgets/space_background.dart` – Animated 16:9 space background.
- `lib/src/widgets/tap_button.dart` – Circular tap button with press effect.
- `lib/src/services/counter_storage.dart` – SharedPreferences persistence.
- `lib/src/services/sound_service.dart` – Water-drop playback (audioplayers).

## Getting Started with Flutter

- [Flutter documentation](https://docs.flutter.dev/)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
