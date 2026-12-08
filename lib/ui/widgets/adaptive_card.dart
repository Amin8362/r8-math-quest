import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import '../../core/theme/game_theme_tokens.dart';

class AdaptiveCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? customSurfaceColor;
  final Color? customBorderColor;

  const AdaptiveCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.customSurfaceColor,
    this.customBorderColor,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = GameThemeTokens.of(context);
    final radius = BorderRadius.circular(tokens.cardRadius);
    final surface = customSurfaceColor ?? tokens.surfaceColor;
    final border = customBorderColor ?? tokens.borderColor;

    final cardContent = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: surface,
        borderRadius: radius,
        border: Border.all(
          color: border,
          width: tokens.mode == GameVisualMode.glassModern ? 1.2 : 2.0,
        ),
        boxShadow: tokens.mode == GameVisualMode.playful
            ? [
                const BoxShadow(
                  color: Color(0x140F172A),
                  offset: Offset(0, 6),
                  blurRadius: 0,
                ),
              ]
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.22),
                  offset: const Offset(0, 10),
                  blurRadius: 24,
                ),
              ],
      ),
      child: child,
    );

    if (tokens.blurSigma > 0.1) {
      return ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: tokens.blurSigma,
            sigmaY: tokens.blurSigma,
          ),
          child: cardContent,
        ),
      );
    }

    return cardContent;
  }
}
