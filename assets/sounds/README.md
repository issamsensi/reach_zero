# Sound assets

Place a short **water-drop** sound file here for the tap feedback:

- **Filename:** `water_drop.wav` (or use the same path in `lib/src/services/sound_service.dart` if you rename)
- **Duration:** 200–300 ms
- **Format:** WAV or AAC (audioplayers supports both)
- **Volume:** Keep the file at low to medium level; the app sets playback volume to 0.35

If `water_drop.wav` is missing, the app still runs; tap sound is simply skipped.

You can use free samples from freesound.org or similar (e.g. search "water drop short").
