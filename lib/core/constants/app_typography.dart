// lib/core/constants/app_typography.dart
//
// ═══════════════════════════════════════════════════════════════════════════
//  LUMIÈRE — TYPOGRAPHY SYSTEM v2
//
//  Font: Inter (Google Fonts)
//  CCSS Spec: Inter was chosen for its clarity and modern utilitarian
//  aesthetic, keeping the food photography as the focal point.
//
//  SCALE (Mobile-first, responsive via AppTextScaler):
//
//    displayXl   56px / 800 — splash screen title only
//    displayLg   48px / 700 — hero/fullscreen headers
//    headlineXl  40px / 700 — main page title
//    headlineLg  28px / 600 — section headers
//    headlineMd  22px / 600 — card titles, modal headers
//    headlineSm  18px / 600 — sub-section titles
//    bodyLg      18px / 400 — large body (intro paragraphs)
//    bodyMd      16px / 400 — standard body text
//    bodySm      14px / 400 — secondary content, descriptions
//    labelLg     14px / 600 — navigation labels, tab labels
//    labelMd     12px / 700 / CAPS — editorial tags, metadata
//    labelSm     11px / 500 — badges, counts
//    statLg      32px / 300 — large numeric displays
//
//  USAGE:
//    Text('Hello', style: AppTypography.headlineXl)
//    Text('Tag', style: AppTypography.labelMd.amber)   ← extension shorthand
// ═══════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  // ─── DISPLAY ──────────────────────────────────────────────────────────────
  /// 56px / 800 — Splash and onboarding only
  static TextStyle get displayXl => _inter(
    size: 56, weight: FontWeight.w800,
    spacing: -2.8, height: 1.0,
    color: AppColors.textPrimary,
  );

  /// 48px / 700 — Full-screen hero headers
  static TextStyle get displayLg => _inter(
    size: 48, weight: FontWeight.w700,
    spacing: -2.4, height: 1.05,
    color: AppColors.textPrimary,
  );

  // ─── HEADLINE ─────────────────────────────────────────────────────────────
  /// 40px / 700 — Main page title (HomeScreen app bar)
  static TextStyle get headlineXl => _inter(
    size: 40, weight: FontWeight.w700,
    spacing: -1.6, height: 1.1,
    color: AppColors.textPrimary,
  );

  /// 28px / 600 — Section headers (recipe category titles)
  static TextStyle get headlineLg => _inter(
    size: 28, weight: FontWeight.w600,
    spacing: -0.84, height: 1.2,
    color: AppColors.textPrimary,
  );

  /// 22px / 600 — Card titles, modal headers
  static TextStyle get headlineMd => _inter(
    size: 22, weight: FontWeight.w600,
    spacing: -0.44, height: 1.25,
    color: AppColors.textPrimary,
  );

  /// 18px / 600 — Sub-section labels, list group headers
  static TextStyle get headlineSm => _inter(
    size: 18, weight: FontWeight.w600,
    spacing: -0.27, height: 1.3,
    color: AppColors.textPrimary,
  );

  // ─── BODY ─────────────────────────────────────────────────────────────────
  /// 18px / 400 — Intro paragraphs, large description text
  static TextStyle get bodyLg => _inter(
    size: 18, weight: FontWeight.w400,
    spacing: 0, height: 1.7,
    color: AppColors.textSecondary,
  );

  /// 16px / 400 — Standard body (descriptions, instructions)
  static TextStyle get bodyMd => _inter(
    size: 16, weight: FontWeight.w400,
    spacing: 0, height: 1.6,
    color: AppColors.textSecondary,
  );

  /// 14px / 400 — Secondary content (metadata, sub-descriptions)
  static TextStyle get bodySm => _inter(
    size: 14, weight: FontWeight.w400,
    spacing: 0, height: 1.55,
    color: AppColors.textSecondary,
  );

  // ─── LABEL ────────────────────────────────────────────────────────────────
  /// 14px / 600 — Navigation labels, strong UI labels
  static TextStyle get labelLg => _inter(
    size: 14, weight: FontWeight.w600,
    spacing: 0, height: 1.2,
    color: AppColors.textPrimary,
  );

  /// 12px / 700 UPPERCASE — Editorial category tags, metadata chips
  /// CCSS spec: "all-caps with wide tracking to denote secondary metadata"
  static TextStyle get labelMd => _inter(
    size: 12, weight: FontWeight.w700,
    spacing: 1.2, height: 1.0,  // 0.1em tracking at 12px
    color: AppColors.textSecondary,
  );

  /// 11px / 500 — Small badges, counts, version numbers
  static TextStyle get labelSm => _inter(
    size: 11, weight: FontWeight.w500,
    spacing: 0.55, height: 1.0,
    color: AppColors.textTertiary,
  );

  // ─── STAT ─────────────────────────────────────────────────────────────────
  /// 32px / 300 — Large numeric displays (ingredient count, timers)
  /// CCSS spec: thin weight for stat values — contrasts with bold labels
  static TextStyle get statLg => _inter(
    size: 32, weight: FontWeight.w300,
    spacing: -0.64, height: 1.0,
    color: AppColors.primary,
  );

  // ─── AMBER ACCENT VARIANTS ────────────────────────────────────────────────
  /// labelMd in amber — for active category tags
  static TextStyle get labelMdAmber => labelMd.copyWith(
    color: AppColors.primaryContainer,
  );

  /// headlineMd in amber — for highlighted section titles
  static TextStyle get headlineMdAmber => headlineMd.copyWith(
    color: AppColors.primaryContainer,
  );

  // ─── PRIVATE FACTORY ──────────────────────────────────────────────────────
  // All styles above call this. Single place to change the font family.
  static TextStyle _inter({
    required double size,
    required FontWeight weight,
    required double spacing,
    required double height,
    required Color color,
  }) =>
      GoogleFonts.inter(
        fontSize: size,
        fontWeight: weight,
        letterSpacing: spacing,
        height: height,
        color: color,
      );
}

// ─── TEXT STYLE EXTENSIONS ────────────────────────────────────────────────────
// Adds shorthand chainable modifiers to any TextStyle.
//
// USAGE EXAMPLES:
//   Text('Category', style: AppTypography.labelMd.amber)
//   Text('Title',    style: AppTypography.headlineMd.secondary)
//   Text('Error',    style: AppTypography.bodySm.error)
//   Text('Header',   style: AppTypography.headlineLg.withSize(24))

extension TextStyleX on TextStyle {
  /// Tints text with the primary amber color
  TextStyle get amber   => copyWith(color: AppColors.primaryContainer);

  /// Primary text color (high contrast)
  TextStyle get primary  => copyWith(color: AppColors.textPrimary);

  /// Secondary text color (warm muted)
  TextStyle get secondary => copyWith(color: AppColors.textSecondary);

  /// Tertiary text color (low contrast hints)
  TextStyle get tertiary  => copyWith(color: AppColors.textTertiary);

  /// Error red text color
  TextStyle get error    => copyWith(color: AppColors.error);

  /// Override font size while keeping all other properties
  TextStyle withSize(double size) => copyWith(fontSize: size);

  /// Override font weight while keeping all other properties
  TextStyle withWeight(FontWeight w) => copyWith(fontWeight: w);

  /// Override color while keeping all other properties
  TextStyle withColor(Color c) => copyWith(color: c);

  /// Add letter spacing while keeping all other properties
  TextStyle withSpacing(double ls) => copyWith(letterSpacing: ls);

  /// Bold variant — weight 700
  TextStyle get bold => copyWith(fontWeight: FontWeight.w700);

  /// Semibold variant — weight 600
  TextStyle get semiBold => copyWith(fontWeight: FontWeight.w600);

  /// Light variant — weight 300
  TextStyle get light => copyWith(fontWeight: FontWeight.w300);
}