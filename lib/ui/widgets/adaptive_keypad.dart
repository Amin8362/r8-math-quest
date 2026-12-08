import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/models/grade_level.dart';
import '../../core/theme/game_theme_tokens.dart';
import 'adaptive_button.dart';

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

  bool get _showAlgebraKeys =>
      grade >= 7 ||
      topic == MathTopic.integers ||
      topic == MathTopic.algebraicExpressions ||
      topic == MathTopic.linearEquations;

  @override
  Widget build(BuildContext context) {
    final tokens = GameThemeTokens.of(context);

    final numberRows = [
      ['7', '8', '9'],
      ['4', '5', '6'],
      ['1', '2', '3'],
      ['0', '⌫', '✓'],
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_showAlgebraKeys) ...[
          Row(
            children: [
              _buildSymbolKey(context, tokens, '-'),
              const SizedBox(width: 8),
              _buildSymbolKey(context, tokens, 'x'),
              const SizedBox(width: 8),
              _buildSymbolKey(context, tokens, '²'),
              const SizedBox(width: 8),
              _buildSymbolKey(context, tokens, '/'),
            ],
          ),
          const SizedBox(height: 8),
        ],
        ...numberRows.map((row) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: row.map((keyLabel) {
                final isLastInRow = keyLabel == row.last;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: isLastInRow ? 0 : 8),
                    child: _buildMainKey(context, tokens, keyLabel),
                  ),
                );
              }).toList(),
            ),
          );
        }),
        Row(
          children: [
            Expanded(
              child: AdaptiveButton(
                isSecondary: true,
                padding: const EdgeInsets.symmetric(vertical: 10),
                onPressed: onClear,
                child: Text(
                  'پاک کردن کل',
                  style: TextStyle(color: tokens.textColor, fontSize: 13),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSymbolKey(
    BuildContext context,
    GameThemeTokens tokens,
    String symbol,
  ) {
    return Expanded(
      child: AdaptiveButton(
        isSecondary: true,
        padding: const EdgeInsets.symmetric(vertical: 10),
        onPressed: () => onKeyPressed(symbol),
        child: Text(
          symbol,
          style: TextStyle(
            color: tokens.accentColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildMainKey(
    BuildContext context,
    GameThemeTokens tokens,
    String label,
  ) {
    if (label == '⌫') {
      return AdaptiveButton(
        isSecondary: true,
        padding: const EdgeInsets.symmetric(vertical: 14),
        onPressed: onBackspace,
        child: Icon(
          Icons.backspace_outlined,
          color: tokens.textColor,
          size: 20,
        ),
      );
    }

    if (label == '✓') {
      return AdaptiveButton(
        padding: const EdgeInsets.symmetric(vertical: 14),
        onPressed: currentInput.trim().isEmpty ? null : onSubmit,
        child: const Icon(
          Icons.check_rounded,
          color: Colors.white,
          size: 22,
        ),
      );
    }

    return AdaptiveButton(
      isSecondary: true,
      padding: const EdgeInsets.symmetric(vertical: 14),
      onPressed: () => onKeyPressed(label),
      child: Text(
        label,
        style: TextStyle(
          color: tokens.textColor,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
