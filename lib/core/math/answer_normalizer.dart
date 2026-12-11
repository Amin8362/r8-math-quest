/// یکسان‌سازی پاسخ کاربر و پاسخ بانک برای داوری قابل‌اعتماد.
class AnswerNormalizer {
  AnswerNormalizer._();

  static const String _fa = '۰۱۲۳۴۵۶۷۸۹';
  static const String _ar = '٠١٢٣٤٥٦٧٨٩';

  static String normalize(String input) {
    final sb = StringBuffer();
    for (final rune in input.runes) {
      final c = String.fromCharCode(rune);
      final fi = _fa.indexOf(c);
      final ai = _ar.indexOf(c);
      if (fi >= 0) {
        sb.write(fi);
      } else if (ai >= 0) {
        sb.write(ai);
      } else if (c == '٫') {
        sb.write('.');
      } else if (c == '−' || c == '–' || c == '—') {
        sb.write('-');
      } else if (c == 'ي') {
        sb.write('ی');
      } else if (c == 'ك') {
        sb.write('ک');
      } else if (c == '،') {
        sb.write(',');
      } else if (RegExp(r'\s').hasMatch(c)) {
        // حذف فاصله
      } else {
        sb.write(c);
      }
    }
    return sb.toString().toLowerCase();
  }

  static String toFa(int value) {
    final s = value.toString();
    final sb = StringBuffer();
    for (final ch in s.split('')) {
      final i = int.tryParse(ch);
      sb.write(i == null ? ch : _fa[i]);
    }
    return sb.toString();
  }

  static List<String> alternatives(String raw) {
    return raw
        .split(' یا ')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  static bool isPureNumber(String raw) {
    final n = normalize(raw);
    return RegExp(r'^-?\d+$').hasMatch(n);
  }

  static List<int> numbersIn(String raw) {
    final n = normalize(raw);
    return RegExp(r'\d+')
        .allMatches(n)
        .map((m) => int.tryParse(m.group(0)!) ?? 0)
        .toList();
  }
}
