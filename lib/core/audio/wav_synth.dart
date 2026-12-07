import 'dart:math';
import 'dart:typed_data';

class WavSynth {
  static const int sampleRate = 22050;

  /// تولید بایت‌های یک فایل WAV سینث‌شده با envelope نرم و بدون کلیک صدا
  static Uint8List generateToneWav({
    required double startFreqHz,
    double? endFreqHz,
    int durationMs = 160,
    double volume = 0.35,
  }) {
    final safeVolume = volume.clamp(0.0, 1.0);
    final numSamples = max(1, (sampleRate * durationMs) ~/ 1000);
    final dataSize = numSamples * 2; // 16-bit = 2 bytes per sample
    final fileSize = 36 + dataSize;

    final buffer = ByteData(44 + dataSize);
    var offset = 0;

    void writeAscii(String s) {
      for (var i = 0; i < s.length; i++) {
        buffer.setUint8(offset++, s.codeUnitAt(i));
      }
    }

    // هدر استاندارد RIFF / WAVE
    writeAscii('RIFF');
    buffer.setUint32(offset, fileSize, Endian.little);
    offset += 4;
    writeAscii('WAVE');

    // فرمت PCM
    writeAscii('fmt ');
    buffer.setUint32(offset, 16, Endian.little); // اندازه Chunk
    offset += 4;
    buffer.setUint16(offset, 1, Endian.little); // فرمت PCM
    offset += 2;
    buffer.setUint16(offset, 1, Endian.little); // تک‌کاناله (Mono)
    offset += 2;
    buffer.setUint32(offset, sampleRate, Endian.little);
    offset += 4;
    buffer.setUint32(offset, sampleRate * 2, Endian.little); // ByteRate
    offset += 4;
    buffer.setUint16(offset, 2, Endian.little); // BlockAlign
    offset += 2;
    buffer.setUint16(offset, 16, Endian.little); // BitsPerSample
    offset += 2;

    // بخش داده‌های صوتی
    writeAscii('data');
    buffer.setUint32(offset, dataSize, Endian.little);
    offset += 4;

    final targetFreq = endFreqHz ?? startFreqHz;
    var phase = 0.0;
    final attackSamples = max(1, (numSamples * 0.1).round());
    final releaseSamples = max(1, (numSamples * 0.25).round());

    for (var i = 0; i < numSamples; i++) {
      final t = numSamples == 1 ? 0.0 : i / (numSamples - 1);
      final freq = startFreqHz + (targetFreq - startFreqHz) * t;
      phase += (2.0 * pi * freq) / sampleRate;

      var envelope = 1.0;
      if (i < attackSamples) {
        envelope = i / attackSamples;
      } else if (i > numSamples - releaseSamples) {
        envelope = max(0.0, (numSamples - i) / releaseSamples);
      }

      final sample = sin(phase) * safeVolume * envelope;
      final pcmValue = (sample * 32767.0).round().clamp(-32768, 32767);
      buffer.setInt16(offset, pcmValue, Endian.little);
      offset += 2;
    }

    return buffer.buffer.asUint8List();
  }

  static Uint8List correctSound() =>
      generateToneWav(startFreqHz: 523.25, endFreqHz: 783.99, durationMs: 150);

  static Uint8List wrongSound() =>
      generateToneWav(startFreqHz: 240.0, endFreqHz: 150.0, durationMs: 200);

  static Uint8List levelUpSound() =>
      generateToneWav(startFreqHz: 587.33, endFreqHz: 1046.5, durationMs: 260);
}
