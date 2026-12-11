import 'dart:typed_data';
import 'package:audioplayers/audioplayers.dart';
import 'wav_synth.dart';

/// پخش‌کننده صداهای سینث‌شده R8 (بدون فایل صوتی خارجی).
/// یک استخر کوچک از پلیرها برای تأخیر کم؛ هر خطا بی‌صدا نادیده گرفته می‌شود
/// تا تجربه بازی هرگز به‌خاطر صدا نشکند.
class SoundEngine {
  SoundEngine._();

  static bool muted = false;

  static final Uint8List _correct = WavSynth.correctSound();
  static final Uint8List _wrong = WavSynth.wrongSound();
  static final Uint8List _levelUp = WavSynth.levelUpSound();

  static final List<AudioPlayer> _pool = [];
  static int _next = 0;

  static AudioPlayer _player() {
    if (_pool.length < 4) {
      final p = AudioPlayer();
      _pool.add(p);
      return p;
    }
    final p = _pool[_next % _pool.length];
    _next++;
    return p;
  }

  static Future<void> _play(Uint8List bytes) async {
    if (muted) return;
    try {
      final p = _player();
      await p.stop();
      await p.play(BytesSource(bytes));
    } catch (_) {
      // صدا اختیاری است؛ شکست پخش نباید بازی را متوقف کند.
    }
  }

  static void correct() => _play(_correct);
  static void wrong() => _play(_wrong);
  static void levelUp() => _play(_levelUp);

  static bool toggleMute() {
    muted = !muted;
    return muted;
  }
}
