import 'package:audioplayers/audioplayers.dart';

class SoundEffects {
  final AudioPlayer _buttonPlayer = AudioPlayer();

  Future<void> _queue = Future<void>.value();
  bool _disposed = false;

  Future<void> playButtonPress() async {
    if (_disposed) return Future<void>.value();

    _queue = _queue.then((_) async {
      if (_disposed) return;

      try {
        await _buttonPlayer.setAudioContext(
          AudioContextConfig(focus: AudioContextConfigFocus.mixWithOthers)
              .build(),
        );

        await _buttonPlayer.setReleaseMode(ReleaseMode.stop);
        await _buttonPlayer.stop();

        if (_disposed) return;

        await _buttonPlayer.play(AssetSource('sounds/ButtonPress.wav'));
      } catch (_) {}
    });
    return _queue;
  }

  Future<void> dispose() async {
    _disposed = true;
    await _queue;

    try {
      await _buttonPlayer.dispose();
    } catch(_) {

    }
  }
}
