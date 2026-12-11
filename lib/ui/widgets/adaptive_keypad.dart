import 'package:flutter/material.dart';
import '../../core/models/grade_level.dart';
import '../../core/theme/game_theme_tokens.dart';

/// کیبورد جمع‌وجور R8: برچسب فارسی، خروجی لاتین (برای مقایسه پاسخ).
/// بدون BackdropFilter روی تک‌تک کلیدها تا روی موبایل روان بماند.
class AdaptiveKeypad extends StatelessWidget {
  final int grade;
  final MathTopic topic;
  final String currentInput;
  final ValueChanged<String> onKeyPressed;
  final VoidCallback onBackspace;
  final VoidCallback onClear;
  final VoidCallback onSubmit;

  const AdaptiveKeypad({
    super.key,
    required this.grade,
    required this.topic,
    required this.currentInput,
    required this.onKeyPressed,
    required this.onBackspace,
    required this.onClear,
    required this.onSubmit,
  });

  static const Map<String, String> _fa = {
    '0': '۰', '1': '۱', '2': '۲', '3': '۳', '4': '۴',
    '5': '۵', '6': '۶', '7': '۷', '8': '۸', '9': '۹',
  };

  bool get _showAlgebraKeys =>
      grade >= 7 ||
      topic == MathTopic.integers ||
      topic == MathTopic.algebraicExpressions ||
      topic == MathTopic.linearEquations;

  @override
  Widget build(BuildContext context) {
    final tokens = GameThemeTokens.of(context);
    final rows = [
      ['7', '8', '9'],
      ['4', '5', '6'],
      ['1', '2', '3'],
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_showAlgebraKeys) ...[
          Row(
            children: [
              for (final s in ['-', 'x', '²', '/']) ...[
                Expanded(child: _symbolKey(tokens, s)),
                const SizedBox(width: 6),
              ],
            ],
          ),
          const SizedBox(height: 6),
        ],
        for (final row in rows) ...[
          Row(
            children: [
              for (int i = 0; i < row.length; i++) ...[
                Expanded(
                  child: _Key(
                    label: _fa[row[i]]!,
                    onTap: () => onKeyPressed(row[i]),
                    tokens: tokens,
                  ),
                ),
                if (i < row.length - 1) const SizedBox(width: 6),
              ],
            ],
          ),
          const SizedBox(height: 6),
        ],
        Row(
          children: [
            Expanded(
              child: _Key(
                label: 'پاک',
                onTap: onClear,
                tokens: tokens,
                tint: tokens.dangerColor,
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: _Key(
                label: _fa['0']!,
                onTap: () => onKeyPressed('0'),
                tokens: tokens,
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: _Key(
                label: '⌫',
                onTap: onBackspace,
                tokens: tokens,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: double.infinity,
          child: _Key(
            label: 'تأیید',
            onTap: currentInput.trim().isEmpty ? null : onSubmit,
            tokens: tokens,
            primary: true,
          ),
        ),
      ],
    );
  }

  Widget _symbolKey(GameThemeTokens tokens, String s) {
    return _Key(
      label: s,
      onTap: () => onKeyPressed(s),
      tokens: tokens,
      tint: tokens.secondaryAccentColor,
      compact: true,
    );
  }
}

class _Key extends StatefulWidget {
  final String label;
  final VoidCallback? onTap;
  final GameThemeTokens tokens;
  final bool primary;
  final Color? tint;
  final bool compact;

  const _Key({
    required this.label,
    required this.onTap,
    required this.tokens,
    this.primary = false,
    this.tint,
    this.compact = false,
  });

  @override
  State<_Key> createState() => _KeyState();
}

class _KeyState extends State<_Key> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final t = widget.tokens;
    final disabled = widget.onTap == null;
    final base = widget.primary
        ? t.accentColor
        : (widget.tint ?? t.surfaceColor);
    final radius = BorderRadius.circular(t.cardRadius * 0.6);

    return GestureDetector(
      onTapDown: disabled ? null : (_) => setState(() => _down = true),
      onTapCancel: () => setState(() => _down = false),
      onTapUp: (_) {
        setState(() => _down = false);
        widget.onTap?.call();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 90),
        padding: EdgeInsets.symmetric(
          vertical: widget.compact ? 8 : 12,
        ),
        decoration: BoxDecoration(
          color: widget.primary
              ? base.withValues(alpha: disabled ? 0.3 : (_down ? 0.5 : 0.28))
              : base.withValues(alpha: disabled ? 0.3 : (_down ? 0.5 : 0.16)),
          borderRadius: radius,
          border: Border.all(
            color: (widget.primary ? t.accentColor : (widget.tint ?? t.borderColor))
                .withValues(alpha: disabled ? 0.3 : 0.8),
            width: 1.2,
          ),
          boxShadow: widget.primary && !disabled
              ? [
                  BoxShadow(
                    color: t.accentColor.withValues(alpha: 0.3),
                    blurRadius: 14,
                    spreadRadius: -2,
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            widget.label,
            textDirection: TextDirection.ltr,
            style: TextStyle(
              color: disabled ? t.mutedTextColor : t.textColor,
              fontSize: widget.compact ? 16 : 19,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
