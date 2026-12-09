import 'dart:ui';
import 'package:material_ui/material_ui.dart';

enum GameVisualMode { playful, dynamic, glassModern }

class GameThemeTokens extends ThemeExtension<GameThemeTokens> {
  final GameVisualMode mode;
  final double cardRadius;
  final double blurSigma;
  final Color surfaceColor;
  final Color borderColor;
  final Color accentColor;
  final Color accentShadowColor;
  final Color textColor;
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
    required this.textColor,
    required this.buttonElevationDepth,
    required this.backgroundGradient,
  });

  factory GameThemeTokens.forGrade(int grade) {
    if (grade <= 5) {
      return const GameThemeTokens(
        mode: GameVisualMode.playful,
        cardRadius: 26,
        blurSigma: 0,
        surfaceColor: Color(0xFFFFFFFF),
        borderColor: Color(0xFFE2E8F0),
        accentColor: Color(0xFFFF9F1C),
        accentShadowColor: Color(0xFFD97706),
        textColor: Color(0xFF1E293B),
        buttonElevationDepth: 6,
        backgroundGradient: [Color(0xFFE0F2FE), Color(0xFFFEF9C3)],
      );
    } else if (grade <= 7) {
      return const GameThemeTokens(
        mode: GameVisualMode.dynamic,
        cardRadius: 18,
        blurSigma: 4,
        surfaceColor: Color(0xFF1E293B),
        borderColor: Color(0xFF38BDF8),
        accentColor: Color(0xFF0EA5E9),
        accentShadowColor: Color(0xFF0369A1),
        textColor: Color(0xFFF8FAFC),
        buttonElevationDepth: 3,
        backgroundGradient: [Color(0xFF0F172A), Color(0xFF1E3A8A)],
      );
    } else {
      return const GameThemeTokens(
        mode: GameVisualMode.glassModern,
        cardRadius: 14,
        blurSigma: 16,
        surfaceColor: Color(0x1FFFFFFF),
        borderColor: Color(0x47FFFFFF),
        accentColor: Color(0xFF38BDF8),
        accentShadowColor: Colors.transparent,
        textColor: Color(0xFFF1F5F9),
        buttonElevationDepth: 0,
        backgroundGradient: [Color(0xFF090D16), Color(0xFF131B2E)],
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
    Color? textColor,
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
      textColor: textColor ?? this.textColor,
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
      textColor: Color.lerp(textColor, other.textColor, t)!,
      buttonElevationDepth:
          lerpDouble(buttonElevationDepth, other.buttonElevationDepth, t)!,
      backgroundGradient: [
        Color.lerp(backgroundGradient[0], other.backgroundGradient[0], t)!,
        Color.lerp(backgroundGradient[1], other.backgroundGradient[1], t)!,
      ],
    );
  }
}
