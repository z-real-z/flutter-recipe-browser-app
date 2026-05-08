// lib/core/constants/app_colors.dart
//
// ═══════════════════════════════════════════════════════════════════════════
//  LUMIÈRE — CINEMATIC CULINARY SPATIAL SYSTEM (CCSS) v2
//  Color Architecture: 3-Layer Token System
//
//  LAYER 1 — PRIMITIVES  raw hex values, only used inside this file
//  LAYER 2 — SEMANTIC    named by role: background, textPrimary, error…
//  LAYER 3 — GLASS       glassmorphism opacity compositions
//
//  RULE: Widget code uses ONLY Layer 2 and Layer 3 names.
//  NEVER hardcode Color(0xFF…) in any widget file.
// ═══════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ─────────────────────────────────────────────────────────────────────────
  // LAYER 1 — PRIMITIVES (private — only AppColors uses these)
  // ─────────────────────────────────────────────────────────────────────────

  static const Color _black          = Color(0xFF000000);
  static const Color _neutral6       = Color(0xFF0E0E0E);
  static const Color _neutral10      = Color(0xFF131313); // AMOLED black
  static const Color _neutral12      = Color(0xFF1B1B1B);
  static const Color _neutral15      = Color(0xFF1F1F1F);
  static const Color _neutral18      = Color(0xFF2A2A2A);
  static const Color _neutral22      = Color(0xFF353535);
  static const Color _neutral24      = Color(0xFF393939);
  static const Color _neutral60      = Color(0xFF9E8E7C);
  static const Color _neutral80      = Color(0xFFD6C4B0);
  static const Color _neutral95      = Color(0xFFE2E2E2);
  static const Color _neutral99      = Color(0xFFF5F1ED);

  static const Color _amber30        = Color(0xFF291800);
  static const Color _amber40        = Color(0xFF452B00);
  static const Color _amber55        = Color(0xFF633F00);
  static const Color _amber65        = Color(0xFF714A00);
  static const Color _amber70        = Color(0xFF825500);
  static const Color _amber80        = Color(0xFFFFB84D); // Core glow amber
  static const Color _amber85        = Color(0xFFFFB951);
  static const Color _amber90        = Color(0xFFFFDCB0);
  static const Color _amber95        = Color(0xFFFFDDB3);

  static const Color _red10          = Color(0xFF690005);
  static const Color _red30          = Color(0xFF93000A);
  static const Color _red80          = Color(0xFFFFB4AB);
  static const Color _red90          = Color(0xFFFFDAD6);

  // ─────────────────────────────────────────────────────────────────────────
  // LAYER 2 — SEMANTIC TOKENS
  // ─────────────────────────────────────────────────────────────────────────

  // ── Page & Surface ───────────────────────────────────────────────────────
  static const Color background              = _neutral10;
  static const Color surface                 = _neutral10;
  static const Color surfaceDim              = _neutral10;
  static const Color surfaceBright           = _neutral24;
  static const Color surfaceContainerLowest  = _neutral6;
  static const Color surfaceContainerLow     = _neutral12;
  static const Color surfaceContainer        = _neutral15;
  static const Color surfaceContainerHigh    = _neutral18;
  static const Color surfaceContainerHighest = _neutral22;

  // ── Text ─────────────────────────────────────────────────────────────────
  /// Headings, primary labels — high contrast
  static const Color textPrimary             = _neutral95;
  /// Body text, descriptions — warm, slightly muted
  static const Color textSecondary           = _neutral80;
  /// Hints, placeholders, metadata — low contrast
  static const Color textTertiary            = _neutral60;
  // Material3 aliases
  static const Color onSurface              = _neutral95;
  static const Color onSurfaceVariant       = _neutral80;
  static const Color inverseSurface         = _neutral95;
  static const Color inverseOnSurface       = _neutral22;

  // ── Primary Brand — Warm Amber ───────────────────────────────────────────
  /// Pale amber — primary text on dark (chip labels, subtle accents)
  static const Color primary                 = _amber90;
  static const Color onPrimary               = _amber40;
  /// Core amber — buttons, active indicators, glows
  static const Color primaryContainer        = _amber80;
  static const Color onPrimaryContainer      = _amber65;
  static const Color inversePrimary          = _amber70;
  /// Slightly brighter ambient glow
  static const Color primaryGlow             = _amber85;
  /// Barely-tinted highlight — very subtle amber wash
  static const Color primarySubtle           = _amber95;

  // ── Borders ───────────────────────────────────────────────────────────────
  static const Color outline                 = _neutral60;
  static const Color outlineVariant          = Color(0xFF514536);

  // ── Error ────────────────────────────────────────────────────────────────
  static const Color error                   = _red80;
  static const Color onError                 = _red10;
  static const Color errorContainer          = _red30;
  static const Color onErrorContainer        = _red90;

  // ── Material surface tint (M3 elevation tinting) ────────────────────────
  static const Color surfaceTint             = _amber85;

  // ── Secondary (neutral warm-grey) ────────────────────────────────────────
  static const Color secondary               = Color(0xFFC6C6C7);
  static const Color onSecondary             = Color(0xFF2F3131);
  static const Color secondaryContainer      = Color(0xFF454747);
  static const Color onSecondaryContainer    = Color(0xFFB4B5B5);

  // ─────────────────────────────────────────────────────────────────────────
  // LAYER 3 — GLASSMORPHISM COMPOSITIONS
  // CCSS spec: backdrop-filter blur(40px), 8% white, amber rim light
  // ─────────────────────────────────────────────────────────────────────────

  /// Default glass panel — rgba(30,30,30, 0.40)
  static const Color glassPanel              = Color(0x661E1E1E);
  /// Amber-tinted glass — active/selected card state
  static const Color glassPanelAmber         = Color(0x40261A08);
  /// Standard 1px amber rim light
  static const Color glassBorder             = Color(0x26FFB951); // 15%
  /// Active/focused amber rim (stronger glow)
  static const Color glassBorderActive       = Color(0x4DFFB951); // 30%
  /// Top-left highlight simulating light from above
  static const Color glassHighlight          = Color(0x0DFFFFFF); // 5%
  static const Color glassHighlightStrong    = Color(0x1AFFFFFF); // 10%

  // ─────────────────────────────────────────────────────────────────────────
  // GLOW PALETTE — Pre-mixed amber shadow/glow colors for BoxShadow
  // ─────────────────────────────────────────────────────────────────────────
  static const Color amberGlow10             = Color(0x1AFFB951);
  static const Color amberGlow15             = Color(0x26FFB951);
  static const Color amberGlow20             = Color(0x33FFB951);
  static const Color amberGlow25             = Color(0x40FFB951);
  static const Color amberGlow30             = Color(0x4DFFB951);
  static const Color amberGlow40             = Color(0x66FFB951);

  static const Color whiteGlow05             = Color(0x0DFFFFFF);
  static const Color whiteGlow10             = Color(0x1AFFFFFF);

  // ─────────────────────────────────────────────────────────────────────────
  // UTILITIES
  // ─────────────────────────────────────────────────────────────────────────

  /// Returns [color] at [opacity] (0.0–1.0).
  /// Use for one-off values not in the named palette.
  static Color withAlpha(Color color, double opacity) =>
      color.withValues(alpha: opacity);

  /// Builds an amber BoxShadow at the given [opacity] and [blurRadius].
  static BoxShadow amberBoxShadow({
    double opacity = 0.20,
    double blurRadius = 20,
    double spreadRadius = -2,
    Offset offset = Offset.zero,
  }) =>
      BoxShadow(
        color: withAlpha(_amber80, opacity),
        blurRadius: blurRadius,
        spreadRadius: spreadRadius,
        offset: offset,
      );

  /// Standard deep elevation shadow (non-colored, environmental occlusion).
  static BoxShadow elevationShadow({
    double opacity = 0.50,
    double blurRadius = 40,
    double spreadRadius = -5,
    Offset offset = const Offset(0, 20),
  }) =>
      BoxShadow(
        color: withAlpha(_black, opacity),
        blurRadius: blurRadius,
        spreadRadius: spreadRadius,
        offset: offset,
      );
}