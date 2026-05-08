

import 'dart:io';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_typography.dart';
import '../constants/app_durations.dart';
import 'glass_container.dart';
import '../../services/api_exception.dart';

class ErrorView extends StatelessWidget {
  /// The raw error object caught by FutureBuilder or try/catch
  final Object error;
  /// Called when the user taps "Try Again"
  final VoidCallback onRetry;
  /// Optional: compact mode for inline errors (no glass panel wrapper)
  final bool compact;

  const ErrorView({
    super.key,
    required this.error,
    required this.onRetry,
    this.compact = false,
  });

  // ─── ERROR CLASSIFIER ────────────────────────────────────────────────────
  _ErrorData _classify() {
    // 1. No internet — most common failure on mobile
    if (error is SocketException) {
      return const _ErrorData(
        icon: Icons.wifi_off_rounded,
        title: 'No Internet Connection',
        message: 'Please check your network connection and try again.',
        iconColor: AppColors.secondary,
      );
    }

    // 2. Timeout — server too slow or offline
    if (error is TimeoutException) {
      return const _ErrorData(
        icon: Icons.timer_off_rounded,
        title: 'Request Timed Out',
        message: 'The server is taking too long to respond. Please try again.',
        iconColor: AppColors.primaryContainer,
      );
    }

    // 3. Non-200 HTTP status — our custom ApiException
    if (error is ApiException) {
      final e = error as ApiException;
      return _ErrorData(
        icon: Icons.cloud_off_rounded,
        title: 'Server Error ${e.statusCode}',
        message: e.message,
        iconColor: AppColors.error,
      );
    }

    // 4. Malformed JSON from API
    if (error is FormatException) {
      return const _ErrorData(
        icon: Icons.data_object_rounded,
        title: 'Unexpected Data Format',
        message: 'The server returned data we could not understand.',
        iconColor: AppColors.secondary,
      );
    }

    // 5. Catch-all — any other Dart/Flutter exception
    return _ErrorData(
      icon: Icons.error_outline_rounded,
      title: 'Something Went Wrong',
      message: 'An unexpected error occurred: ${error.toString()}',
      iconColor: AppColors.error,
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = _classify();

    if (compact) return _CompactError(data: data, onRetry: onRetry);

    return Center(
      child: Padding(
        padding: AppSpacing.screenPadding,
        child: GlassContainer(
          padding: AppSpacing.glassPadding,
          showTopGlow: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Icon with circular glow ring ─────────────────────────────
              Container(
                width: 80, height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: data.iconColor.withValues(alpha: 0.10),
                  border: Border.all(
                    color: data.iconColor.withValues(alpha: 0.25),
                    width: 1,
                  ),
                ),
                child: Icon(data.icon, size: 34, color: data.iconColor),
              ),

              const SizedBox(height: AppSpacing.xl),

              // ── Title ─────────────────────────────────────────────────────
              Text(
                data.title,
                style: AppTypography.headlineMd.withSize(20),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.sm),

              // ── Message ───────────────────────────────────────────────────
              Text(
                data.message,
                style: AppTypography.bodySm,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: AppSpacing.xxl),

              // ── Retry CTA ─────────────────────────────────────────────────
              // ASSIGNMENT §4.5: "Retry button that brings data back after
              // re-enabling internet"
              SizedBox(
                width: double.infinity,
                child: GlassButton(
                  label: 'Try Again',
                  icon: Icons.refresh_rounded,
                  onTap: onRetry,
                ),
              ),
            ],
          ),
        ),
      ),
    )
    // Animate: fade + slide up from slightly below
    .animate()
    .fadeIn(duration: AppDurations.standard, curve: AppCurves.enter)
    .slideY(begin: 0.05, end: 0, duration: AppDurations.standard, curve: AppCurves.enter);
  }
}

// ─── COMPACT ERROR ────────────────────────────────────────────────────────────
/// Inline compact error — for embedding inside a card or list, no glass panel.
class _CompactError extends StatelessWidget {
  final _ErrorData data;
  final VoidCallback onRetry;

  const _CompactError({required this.data, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(data.icon, size: 32, color: data.iconColor),
          const SizedBox(height: AppSpacing.sm),
          Text(data.title, style: AppTypography.labelLg, textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.xxs),
          Text(data.message, style: AppTypography.labelSm, textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.md),
          GlassButton(label: 'Retry', icon: Icons.refresh_rounded, onTap: onRetry),
        ],
      ),
    );
  }
}

// ─── PRIVATE DATA CLASS ───────────────────────────────────────────────────────
class _ErrorData {
  final IconData icon;
  final String title;
  final String message;
  final Color iconColor;

  const _ErrorData({
    required this.icon,
    required this.title,
    required this.message,
    required this.iconColor,
  });
}