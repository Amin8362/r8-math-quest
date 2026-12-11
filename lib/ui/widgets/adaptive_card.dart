import 'dart:ui';
import 'package:flutter/material.dart';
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
          color: tokens.mode == GameVisualMode.playful
              ? border
              : border.withValues(alpha: 0.85),
          width: tokens.mode == GameVisualMode.playful ? 2.0 : 1.3,
        ),
        boxShadow: tokens.mode == GameVisualMode.playful
            ? [
                BoxShadow(
                  color: tokens.accentShadowColor.withValues(alpha: 0.18),
                  offset: const Offset(0, 6),
                  blurRadius: 0,
                ),
              ]
            : [
                BoxShadow(
                  color: tokens.accentColor.withValues(alpha: 0.16),
                  offset: const Offset(0, 0),
                  blurRadius: 22,
                  spreadRadius: -4,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.35),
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
