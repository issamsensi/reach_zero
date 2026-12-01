import 'package:audioplayers/audioplayers.dart';

/// Plays a short water-drop sound on tap. Fails gracefully if asset is missing.
class SoundService {
  SoundService._();
  static final SoundService _instance = SoundService._();
  static SoundService get instance => _instance;

  static const String _assetPath = 'sounds/water_drop.wav';
  AudioPlayer? _player;

  Future<void> _ensurePlayer() async {
    if (_player != null) return;
    _player = AudioPlayer();
    await _player!.setReleaseMode(ReleaseMode.stop);
    await _player!.setVolume(0.35);
  }

  /// Plays the water-drop sound once. No-op if asset is missing or on error.
  Future<void> playWaterDrop() async {
    try {
      await _ensurePlayer();
      await _player!.play(AssetSource(_assetPath));
    } catch (_) {
      // Asset missing or playback error: fail silently
    }
  }

  void dispose() {
    _player?.dispose();
    _player = null;
  }
}
