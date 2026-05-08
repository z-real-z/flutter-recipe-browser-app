
import 'dart:ui';
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_typography.dart';
import '../constants/app_durations.dart';
import '../constants/app_shadows.dart';

// ─── GLASS CONTAINER ──────────────────────────────────────────────────────────
/// The base glass panel widget. Wraps content in frosted glassmorphism.
/// Use this for: panels, sections, modals, any non-interactive container.
/// For tappable cards, use [GlassCard] instead.
class GlassContainer extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final double blurStrength;
  final Color? backgroundColor;
  final bool showAmberBorder;
  final Color? borderColor;
  final double borderWidth;
  final bool showTopGlow;
  final List<BoxShadow>? boxShadow;

  const GlassContainer({
    super.key,
    required this.child,
    this.borderRadius = AppRadius.card,
    this.padding,
    this.blurStrength = AppElevation.l3,
    this.backgroundColor,
    this.showAmberBorder = false,
    this.borderColor,
    this.borderWidth = 1.0,
    this.showTopGlow = false,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurStrength, sigmaY: blurStrength),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            color: backgroundColor ?? AppColors.glassPanel,
            // Gradient rim light — light appears to come from top-left
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.glassHighlightStrong,
                Colors.transparent,
              ],
              stops: const [0.0, 0.6],
            ),
            border: Border.all(
              color: showAmberBorder
                  ? AppColors.glassBorderActive
                  : borderColor ?? AppColors.glassBorder,
              width: borderWidth,
            ),
            boxShadow: boxShadow ?? AppShadows.card,
          ),
          child: Stack(
            children: [
              // Top-edge amber rim light (CCSS "Level 3 active element" spec)
              if (showTopGlow)
                Positioned(
                  top: 0, left: 20, right: 20,
                  child: Container(
                    height: 1,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [
                        Colors.transparent,
                        AppColors.primaryGlow.withValues(alpha: 0.5),
                        Colors.transparent,
                      ]),
                    ),
                  ),
                ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

// ─── GLASS CARD ───────────────────────────────────────────────────────────────
/// A tappable glass panel with an animated press state.
/// Use this for: category cards, meal list items, any clickable card.
///
/// The press animation:
///   - Scale: 1.0 → 0.975 (subtle physical press feeling)
///   - Shadow: deepens on press (z-axis lift feedback)
///   - Glow: amber border appears on press start
class GlassCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final bool showAmberBorderOnHover;

  const GlassCard({
    super.key,
    required this.child,
    this.onTap,
    this.borderRadius = AppRadius.lg,
    this.padding,
    this.showAmberBorderOnHover = true,
  });

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppDurations.micro,    // 80ms — instant physical feel
      reverseDuration: AppDurations.fast, // 200ms — slightly slower release
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.975).animate(
      CurvedAnimation(parent: _controller, curve: AppCurves.pressDown),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails _) {
    setState(() => _isPressed = true);
    _controller.forward();
  }

  void _onTapUp(TapUpDetails _) {
    setState(() => _isPressed = false);
    _controller.reverse();
  }

  void _onTapCancel() {
    setState(() => _isPressed = false);
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      onTap: widget.onTap,
      child: ScaleTransition(
        scale: _scaleAnim,
        child: GlassContainer(
          borderRadius: widget.borderRadius,
          padding: widget.padding,
          showAmberBorder: _isPressed && widget.showAmberBorderOnHover,
          showTopGlow: true,
          boxShadow: _isPressed ? AppShadows.cardHover : AppShadows.card,
          child: widget.child,
        ),
      ),
    );
  }
}

// ─── GLASS BUTTON (Primary CTA) ───────────────────────────────────────────────
/// The primary amber "cinematic button" from the CCSS spec.
/// "Buttons should feel like physical glass — primary state uses a warm
///  amber glow effect that spills outside the border."
class GlassButton extends StatefulWidget {
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool isLoading;

  const GlassButton({
    super.key,
    required this.label,
    this.onTap,
    this.icon,
    this.isLoading = false,
  });

  @override
  State<GlassButton> createState() => _GlassButtonState();
}

class _GlassButtonState extends State<GlassButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppDurations.micro,
      reverseDuration: AppDurations.fast,
    );
    _scale = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _controller, curve: AppCurves.pressDown),
    );
  }

  @override
  void dispose() => _controller.dispose();

  @override
  Widget build(BuildContext context) {
    final isDisabled = widget.onTap == null || widget.isLoading;

    return GestureDetector(
      onTapDown: isDisabled ? null : (_) => _controller.forward(),
      onTapUp: isDisabled ? null : (_) { _controller.reverse(); widget.onTap?.call(); },
      onTapCancel: isDisabled ? null : () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: AnimatedContainer(
          duration: AppDurations.fast,
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.md,
            horizontal: AppSpacing.xxl,
          ),
          decoration: BoxDecoration(
            borderRadius: AppRadius.rPill,
            gradient: LinearGradient(
              colors: [
                AppColors.primaryContainer.withValues(alpha: isDisabled ? 0.10 : 0.25),
                AppColors.primaryGlow.withValues(alpha: isDisabled ? 0.05 : 0.12),
              ],
            ),
            border: Border.all(
              color: AppColors.primaryContainer.withValues(alpha: isDisabled ? 0.20 : 0.45),
            ),
            boxShadow: isDisabled ? null : AppShadows.amberGlow,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.isLoading) ...[
                SizedBox(
                  width: 16, height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.primaryContainer,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
              ] else if (widget.icon != null) ...[
                Icon(widget.icon, color: AppColors.primaryContainer, size: 16),
                const SizedBox(width: AppSpacing.xs),
              ],
              Text(
                widget.label.toUpperCase(),
                style: AppTypography.labelMd.copyWith(
                  color: isDisabled
                      ? AppColors.textTertiary
                      : AppColors.primaryContainer,
                  letterSpacing: 2.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── GLASS CHIP ───────────────────────────────────────────────────────────────
/// CCSS "Spatial Chip" — for ingredient tags and filter labels.
/// "Semi-translucent capsules that float slightly above the main card surface."
class GlassChip extends StatelessWidget {
  final String label;
  final String? value;
  final bool isActive;
  final VoidCallback? onTap;

  const GlassChip({
    super.key,
    required this.label,
    this.value,
    this.isActive = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppDurations.fast,
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xxs + 2,
        ),
        decoration: BoxDecoration(
          borderRadius: AppRadius.rPill,
          color: isActive
              ? AppColors.primaryContainer.withValues(alpha: 0.15)
              : AppColors.surfaceContainerHigh,
          border: Border.all(
            color: isActive
                ? AppColors.glassBorderActive
                : AppColors.outlineVariant,
            width: 1,
          ),
          boxShadow: isActive ? AppShadows.amberGlowSubtle : null,
        ),
        child: value != null
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(value!, style: AppTypography.labelSm.copyWith(
                    color: AppColors.primaryContainer,
                    fontWeight: FontWeight.w600,
                  )),
                  const SizedBox(width: AppSpacing.xxs),
                  Text(label, style: AppTypography.labelSm),
                ],
              )
            : Text(
                label,
                style: AppTypography.labelMd.copyWith(
                  color: isActive ? AppColors.primaryContainer : AppColors.textSecondary,
                ),
              ),
      ),
    );
  }
}

// ─── GLASS BADGE ──────────────────────────────────────────────────────────────
/// Small info badge — for "Italian", "Beef", "Easy" labels on detail screen.
class GlassBadge extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color? color;

  const GlassBadge({
    super.key,
    required this.label,
    this.icon,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final badgeColor = color ?? AppColors.textTertiary;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs + 2,
      ),
      decoration: BoxDecoration(
        borderRadius: AppRadius.rPill,
        color: badgeColor.withValues(alpha: 0.10),
        border: Border.all(
          color: badgeColor.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: badgeColor),
            const SizedBox(width: AppSpacing.xxs),
          ],
          Text(
            label,
            style: AppTypography.labelMd.copyWith(color: badgeColor),
          ),
        ],
      ),
    );
  }
}