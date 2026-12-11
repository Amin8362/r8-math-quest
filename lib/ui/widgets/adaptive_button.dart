import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/game_theme_tokens.dart';

class AdaptiveButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final Color? color;
  final Color? shadowColor;
  final EdgeInsetsGeometry padding;
  final bool isSecondary;

  const AdaptiveButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.color,
    this.shadowColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
    this.isSecondary = false,
  });

  @override
  State<AdaptiveButton> createState() => _AdaptiveButtonState();
}

class _AdaptiveButtonState extends State<AdaptiveButton> {
  bool _isPressed = false;

  void _handleTapDown(TapDownDetails _) {
    if (widget.onPressed == null) return;
    setState(() => _isPressed = true);
    HapticFeedback.lightImpact();
  }

  void _handleTapUp(TapUpDetails _) {
    if (widget.onPressed == null) return;
    setState(() => _isPressed = false);
    widget.onPressed?.call();
  }

  void _handleTapCancel() {
    if (_isPressed) setState(() => _isPressed = false);
  }

  @override
  Widget build(BuildContext context) {
    final tokens = GameThemeTokens.of(context);
    final isDisabled = widget.onPressed == null;
    final radius = BorderRadius.circular(tokens.cardRadius * 0.85);

    final baseColor = widget.color ??
        (widget.isSecondary ? tokens.surfaceColor : tokens.accentColor);
    final lipColor = widget.shadowColor ??
        (widget.isSecondary
            ? tokens.borderColor
            : tokens.accentShadowColor);

    final depth = isDisabled ? 0.0 : tokens.buttonElevationDepth;
    final currentOffset = _isPressed ? depth : 0.0;

    if (tokens.mode == GameVisualMode.glassModern) {
      return GestureDetector(
        onTapDown: _handleTapDown,
        onTapUp: _handleTapUp,
        onTapCancel: _handleTapCancel,
        child: AnimatedScale(
          scale: _isPressed ? 0.96 : 1.0,
          duration: const Duration(milliseconds: 110),
          curve: Curves.easeOutCubic,
          child: ClipRRect(
            borderRadius: radius,
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 140),
                padding: widget.padding,
                decoration: BoxDecoration(
                  color: widget.isSecondary
                      ? baseColor
                      : baseColor.withValues(alpha: _isPressed ? 0.34 : 0.18),
                  borderRadius: radius,
                  border: Border.all(
                    color: widget.isSecondary
                        ? tokens.borderColor.withValues(alpha: 0.7)
                        : baseColor.withValues(alpha: 0.9),
                    width: 1.3,
                  ),
                  boxShadow: widget.isSecondary
                      ? null
                      : [
                          BoxShadow(
                            color: baseColor.withValues(alpha: 0.3),
                            blurRadius: 16,
                            spreadRadius: -2,
                          ),
                        ],
                ),
                child: DefaultTextStyle.merge(
                  style: TextStyle(
                    color: isDisabled
                        ? tokens.mutedTextColor
                        : tokens.textColor,
                    fontWeight: FontWeight.w600,
                  ),
                  child: Center(child: widget.child),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return GestureDetector(
      onTapDown: _handleTapDown,
      onTapUp: _handleTapUp,
      onTapCancel: _handleTapCancel,
      child: Padding(
        padding: EdgeInsets.only(bottom: depth),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 80),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, currentOffset, 0),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: isDisabled
                ? baseColor.withValues(alpha: 0.45)
                : baseColor,
            borderRadius: radius,
            border: widget.isSecondary
                ? Border.all(color: tokens.borderColor, width: 1.8)
                : null,
            boxShadow: [
              if (!isDisabled)
                BoxShadow(
                  color: lipColor,
                  offset: Offset(0, depth - currentOffset),
                  blurRadius: 0,
                ),
            ],
          ),
          child: DefaultTextStyle.merge(
            style: TextStyle(
              color: widget.isSecondary ? tokens.textColor : Colors.white,
              fontWeight: FontWeight.w700,
            ),
            child: Center(child: widget.child),
          ),
        ),
      ),
    );
  }
}
