import 'dart:ui';
import 'package:flutter/material.dart';

enum GameVisualMode { playful, dynamic, glassModern }

/// پالت رسمی R8Force: مشکی عمیق + فیروزه‌ای نئونی + طلایی.
/// برای هر مقطع، شدت و روشنایی پالت تنظیم می‌شود ولی امضای برند ثابت می‌ماند.
class GameThemeTokens extends ThemeExtension<GameThemeTokens> {
  final GameVisualMode mode;
  final double cardRadius;
  final double blurSigma;
  final Color surfaceColor;
  final Color borderColor;
  final Color accentColor;
  final Color accentShadowColor;
  final Color secondaryAccentColor;
  final Color tertiaryColor;
  final Color successColor;
  final Color dangerColor;
  final Color warningColor;
  final Color textColor;
  final Color mutedTextColor;
  final Color gridColor;
  final double buttonElevationDepth;
  final List<Color> backgroundGradient;

  const GameThemeTokens({
    required this.mode,
    required this.cardRadius,
    required this.blurSigma,
    required this.surfaceColor,
    required this.borderColor,
    required this.accentColor,
    required this.accentShadowColor,
    required this.secondaryAccentColor,
    required this.tertiaryColor,
    required this.successColor,
    required this.dangerColor,
    required this.warningColor,
    required this.textColor,
    required this.mutedTextColor,
    required this.gridColor,
    required this.buttonElevationDepth,
    required this.backgroundGradient,
  });

  factory GameThemeTokens.forGrade(int grade) {
    if (grade <= 3) {
      return const GameThemeTokens(
        mode: GameVisualMode.playful,
        cardRadius: 26,
        blurSigma: 0,
        surfaceColor: Color(0xFFFFFFFF),
        borderColor: Color(0xFF00B4D8),
        accentColor: Color(0xFF00B4D8),
        accentShadowColor: Color(0xFF0891B2),
        secondaryAccentColor: Color(0xFFFFC93C),
        tertiaryColor: Color(0xFFA855F7),
        successColor: Color(0xFF22C55E),
        dangerColor: Color(0xFFEF4444),
        warningColor: Color(0xFFF59E0B),
        textColor: Color(0xFF0F172A),
        mutedTextColor: Color(0xFF475569),
        gridColor: Color(0xFF7DD3FC),
        buttonElevationDepth: 6,
        backgroundGradient: [Color(0xFFE0F2FE), Color(0xFFFEF3C7)],
      );
    } else if (grade <= 6) {
      return const GameThemeTokens(
        mode: GameVisualMode.dynamic,
        cardRadius: 20,
        blurSigma: 6,
        surfaceColor: Color(0xF0251C54),
        borderColor: Color(0xFF00D4FF),
        accentColor: Color(0xFF00D4FF),
        accentShadowColor: Color(0xFF0891B2),
        secondaryAccentColor: Color(0xFFFFD166),
        tertiaryColor: Color(0xFFC084FC),
        successColor: Color(0xFF34D399),
        dangerColor: Color(0xFFFB7185),
        warningColor: Color(0xFFFBBF24),
        textColor: Color(0xFFF8FAFC),
        mutedTextColor: Color(0xFFC4B5FD),
        gridColor: Color(0xFF6D28D9),
        buttonElevationDepth: 4,
        backgroundGradient: [Color(0xFF1B1035), Color(0xFF312E81)],
      );
    } else if (grade <= 9) {
      return const GameThemeTokens(
        mode: GameVisualMode.glassModern,
        cardRadius: 16,
        blurSigma: 14,
        surfaceColor: Color(0x330F172A),
        borderColor: Color(0xFF00E5FF),
        accentColor: Color(0xFF00E5FF),
        accentShadowColor: Color(0xFF0891B2),
        secondaryAccentColor: Color(0xFFF0C040),
        tertiaryColor: Color(0xFFA78BFA),
        successColor: Color(0xFF34D399),
        dangerColor: Color(0xFFFF4D6D),
        warningColor: Color(0xFFFBBF24),
        textColor: Color(0xFFF1F5F9),
        mutedTextColor: Color(0xFF94A3B8),
        gridColor: Color(0xFF164E63),
        buttonElevationDepth: 0,
        backgroundGradient: [Color(0xFF0A1220), Color(0xFF12233F)],
      );
    } else {
      return const GameThemeTokens(
        mode: GameVisualMode.glassModern,
        cardRadius: 14,
        blurSigma: 18,
        surfaceColor: Color(0x2E0A0E17),
        borderColor: Color(0xFF00D4FF),
        accentColor: Color(0xFF00D4FF),
        accentShadowColor: Color(0xFF0891B2),
        secondaryAccentColor: Color(0xFFD4AF37),
        tertiaryColor: Color(0xFFB44CFF),
        successColor: Color(0xFF22C55E),
        dangerColor: Color(0xFFFF4D6D),
        warningColor: Color(0xFFF59E0B),
        textColor: Color(0xFFF8FAFC),
        mutedTextColor: Color(0xFF8FA3B8),
        gridColor: Color(0xFF123A4A),
        buttonElevationDepth: 0,
        backgroundGradient: [Color(0xFF070B14), Color(0xFF101826)],
      );
    }
  }

  static GameThemeTokens of(BuildContext context) {
    return Theme.of(context).extension<GameThemeTokens>() ??
        GameThemeTokens.forGrade(4);
  }

  @override
  GameThemeTokens copyWith({
    GameVisualMode? mode,
    double? cardRadius,
    double? blurSigma,
    Color? surfaceColor,
    Color? borderColor,
    Color? accentColor,
    Color? accentShadowColor,
    Color? secondaryAccentColor,
    Color? tertiaryColor,
    Color? successColor,
    Color? dangerColor,
    Color? warningColor,
    Color? textColor,
    Color? mutedTextColor,
    Color? gridColor,
    double? buttonElevationDepth,
    List<Color>? backgroundGradient,
  }) {
    return GameThemeTokens(
      mode: mode ?? this.mode,
      cardRadius: cardRadius ?? this.cardRadius,
      blurSigma: blurSigma ?? this.blurSigma,
      surfaceColor: surfaceColor ?? this.surfaceColor,
      borderColor: borderColor ?? this.borderColor,
      accentColor: accentColor ?? this.accentColor,
      accentShadowColor: accentShadowColor ?? this.accentShadowColor,
      secondaryAccentColor: secondaryAccentColor ?? this.secondaryAccentColor,
      tertiaryColor: tertiaryColor ?? this.tertiaryColor,
      successColor: successColor ?? this.successColor,
      dangerColor: dangerColor ?? this.dangerColor,
      warningColor: warningColor ?? this.warningColor,
      textColor: textColor ?? this.textColor,
      mutedTextColor: mutedTextColor ?? this.mutedTextColor,
      gridColor: gridColor ?? this.gridColor,
      buttonElevationDepth: buttonElevationDepth ?? this.buttonElevationDepth,
      backgroundGradient: backgroundGradient ?? this.backgroundGradient,
    );
  }

  @override
  GameThemeTokens lerp(ThemeExtension<GameThemeTokens>? other, double t) {
    if (other is! GameThemeTokens) return this;
    return GameThemeTokens(
      mode: t < 0.5 ? mode : other.mode,
      cardRadius: lerpDouble(cardRadius, other.cardRadius, t)!,
      blurSigma: lerpDouble(blurSigma, other.blurSigma, t)!,
      surfaceColor: Color.lerp(surfaceColor, other.surfaceColor, t)!,
      borderColor: Color.lerp(borderColor, other.borderColor, t)!,
      accentColor: Color.lerp(accentColor, other.accentColor, t)!,
      accentShadowColor:
          Color.lerp(accentShadowColor, other.accentShadowColor, t)!,
      secondaryAccentColor:
          Color.lerp(secondaryAccentColor, other.secondaryAccentColor, t)!,
      tertiaryColor: Color.lerp(tertiaryColor, other.tertiaryColor, t)!,
      successColor: Color.lerp(successColor, other.successColor, t)!,
      dangerColor: Color.lerp(dangerColor, other.dangerColor, t)!,
      warningColor: Color.lerp(warningColor, other.warningColor, t)!,
      textColor: Color.lerp(textColor, other.textColor, t)!,
      mutedTextColor: Color.lerp(mutedTextColor, other.mutedTextColor, t)!,
      gridColor: Color.lerp(gridColor, other.gridColor, t)!,
      buttonElevationDepth:
          lerpDouble(buttonElevationDepth, other.buttonElevationDepth, t)!,
      backgroundGradient: [
        Color.lerp(backgroundGradient[0], other.backgroundGradient[0], t)!,
        Color.lerp(backgroundGradient[1], other.backgroundGradient[1], t)!,
      ],
    );
  }
}
