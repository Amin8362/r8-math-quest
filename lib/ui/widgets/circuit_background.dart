import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/theme/game_theme_tokens.dart';

/// پس‌زمینه مدار چاپی R8Force: شبکه + ترک‌های右-angle + گره‌های نئونی.
/// کاملاً ایستا و ارزان؛ فقط با تغییر تم یا اندازه دوباره رنگ می‌شود.
class CircuitBackground extends StatelessWidget {
  const CircuitBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final t = GameThemeTokens.of(context);
    return CustomPaint(
      painter: _CircuitPainter(
        grid: t.gridColor,
        accent: t.accentColor,
        gold: t.secondaryAccentColor,
        tertiary: t.tertiaryColor,
      ),
      child: const SizedBox.expand(),
    );
  }
}

class _CircuitPainter extends CustomPainter {
  final Color grid;
  final Color accent;
  final Color gold;
  final Color tertiary;

  _CircuitPainter({
    required this.grid,
    required this.accent,
    required this.gold,
    required this.tertiary,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = grid.withValues(alpha: 0.16)
      ..strokeWidth = 1;
    const step = 34.0;
    for (double x = 0; x <= size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y <= size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final rnd = Random(8);
    final tracePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final nodePaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < 16; i++) {
      final color = i % 3 == 0
          ? gold
          : (i % 3 == 1 ? accent : tertiary);
      tracePaint.color = color.withValues(alpha: 0.28);
      nodePaint.color = color.withValues(alpha: 0.5);

      var x = (rnd.nextInt((size.width / step).ceil()) * step).toDouble();
      var y = (rnd.nextInt((size.height / step).ceil()) * step).toDouble();
      final path = Path()..moveTo(x, y);
      for (int s = 0; s < 4; s++) {
        if (rnd.nextBool()) {
          x += (rnd.nextInt(5) - 2) * step;
        } else {
          y += (rnd.nextInt(5) - 2) * step;
        }
        x = x.clamp(0.0, size.width);
        y = y.clamp(0.0, size.height);
        path.lineTo(x, y);
      }
      canvas.drawPath(path, tracePaint);
      canvas.drawCircle(Offset(x, y), 3, nodePaint);
    }
  }

  @override
  bool shouldRepaint(covariant _CircuitPainter oldDelegate) =>
      oldDelegate.grid != grid ||
      oldDelegate.accent != accent ||
      oldDelegate.gold != gold ||
      oldDelegate.tertiary != tertiary;
}
