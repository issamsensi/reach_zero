import 'package:audioplayers/audioplayers.dart';

class AudioService {
  final AudioPlayer _audioPlayer = AudioPlayer();
  
  // Preload the sound to avoid latency on first play
  Future<void> init() async {
    await _audioPlayer.setSource(AssetSource('sounds/water_drop.wav'));
  }

  Future<void> playDropSound() async {
    // Stop previous sound if playing to allow rapid tapping
    await _audioPlayer.stop();
    await _audioPlayer.resume(); 
    // Note: for very rapid sounds, creating multiple instances might be better, 
    // but for this requirement, stopping and re-playing usually suffices for a clean effect.
    // Alternatively, we can just play since we set source in init.
    // Let's use play directly with AssetSource for simplicity and reliability in the latest version:
    await _audioPlayer.play(AssetSource('sounds/water_drop.wav'));
  }

  void dispose() {
    _audioPlayer.dispose();
  }
}
