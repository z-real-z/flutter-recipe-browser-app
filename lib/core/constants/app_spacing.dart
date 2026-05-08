// lib/core/constants/app_spacing.dart
//
// ═══════════════════════════════════════════════════════════════════════════
//  LUMIÈRE — SPACING & LAYOUT CONSTANTS
//
//  All spacing in the app derives from an 8px base unit (the CCSS spec).
//  Every margin, padding, and gap must be a multiple of 4 or 8.
//
//  WHY CONSTANTS MATTER:
//  Without this file, developers write SizedBox(height: 16), then
//  SizedBox(height: 14), then SizedBox(height: 18) — and the UI becomes
//  visually inconsistent. With constants, every gap is intentional.
//
//  USAGE:
//    Padding(padding: EdgeInsets.all(AppSpacing.md))
//    SizedBox(height: AppSpacing.lg)
//    BorderRadius.circular(AppRadius.card)
// ═══════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

// ─── SPACING SCALE ────────────────────────────────────────────────────────────
// Based on an 8px unit system. xs→xxl covers all common spacings.
class AppSpacing {
  AppSpacing._();

  // ── Base unit ──────────────────────────────────────────────────────────────
  /// The CCSS base unit — 8px. All spacing is a multiple of this.
  static const double unit = 8.0;

  // ── Scale ──────────────────────────────────────────────────────────────────
  /// 4px — micro gap, icon-to-label spacing
  static const double xxs  = 4.0;
  /// 8px — tight component spacing (badge padding, icon insets)
  static const double xs   = 8.0;
  /// 12px — compact spacing (chip padding, small list gaps)
  static const double sm   = 12.0;
  /// 16px — standard gap (list item spacing, row padding)
  static const double md   = 16.0;
  /// 20px — comfortable gap (section padding, card inner padding)
  static const double lg   = 20.0;
  /// 24px — CCSS glass-padding — the primary inset for glass panels
  static const double xl   = 24.0;
  /// 32px — CCSS container-padding — screen horizontal margins
  static const double xxl  = 32.0;
  /// 40px — section dividers, large hero gaps
  static const double xxxl = 40.0;
  /// 56px — very generous separation (above hero titles)
  static const double huge = 56.0;
  /// 80px — bottom scroll padding, floating button clearance
  static const double jumbo = 80.0;

  // ── Screen Edge Insets ─────────────────────────────────────────────────────
  /// Standard horizontal screen padding — 20px
  static const double screenH = 20.0;
  /// Standard vertical screen padding — 16px
  static const double screenV = 16.0;
  /// EdgeInsets for the standard screen content padding
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: screenH,
    vertical: screenV,
  );
  /// Horizontal-only screen padding
  static const EdgeInsets screenHPadding = EdgeInsets.symmetric(
    horizontal: screenH,
  );

  // ── Glass Panel Insets ─────────────────────────────────────────────────────
  /// Inner padding for all GlassContainer / GlassCard widgets — 24px
  static const EdgeInsets glassPadding = EdgeInsets.all(xl);
  /// Compact glass panel padding — 16px (used in small chips/badges)
  static const EdgeInsets glassCompact = EdgeInsets.all(md);

  // ── Card Insets ───────────────────────────────────────────────────────────
  static const EdgeInsets cardPadding = EdgeInsets.all(lg);
  static const EdgeInsets cardPaddingH = EdgeInsets.symmetric(horizontal: lg);
  static const EdgeInsets cardPaddingV = EdgeInsets.symmetric(vertical: lg);

  // ── List Item Insets ──────────────────────────────────────────────────────
  static const EdgeInsets listItemPadding = EdgeInsets.symmetric(
    horizontal: screenH,
    vertical: sm,
  );
}

// ─── BORDER RADIUS SCALE ──────────────────────────────────────────────────────
// Every corner radius in the app comes from this class.
// Consistent rounding is a key visual differentiator of luxury apps.
class AppRadius {
  AppRadius._();

  /// 4px — subtle rounding on small elements (dividers, progress bars)
  static const double xs    = 4.0;
  /// 8px — chips, tags, small buttons
  static const double sm    = 8.0;
  /// 12px — input fields, small cards
  static const double md    = 12.0;
  /// 16px — standard card corner (CCSS 1rem default)
  static const double card  = 16.0;
  /// 20px — main GlassCard / hero card corners
  static const double lg    = 20.0;
  /// 24px — large container panels, modals
  static const double xl    = 24.0;
  /// 32px — very rounded containers (bottom sheets)
  static const double xxl   = 32.0;
  /// 9999px — pill / fully rounded (CCSS buttons spec)
  static const double pill  = 999.0;

  // ── Pre-built BorderRadius objects ────────────────────────────────────────
  static BorderRadius get rXs    => BorderRadius.circular(xs);
  static BorderRadius get rSm    => BorderRadius.circular(sm);
  static BorderRadius get rMd    => BorderRadius.circular(md);
  static BorderRadius get rCard  => BorderRadius.circular(card);
  static BorderRadius get rLg    => BorderRadius.circular(lg);
  static BorderRadius get rXl    => BorderRadius.circular(xl);
  static BorderRadius get rPill  => BorderRadius.circular(pill);

  /// Top corners only — for bottom sheets and cards attached to screen bottom
  static BorderRadius get rTopLg => const BorderRadius.only(
    topLeft: Radius.circular(lg),
    topRight: Radius.circular(lg),
  );

  /// Bottom corners only — for headers attached to screen top
  static BorderRadius get rBottomLg => const BorderRadius.only(
    bottomLeft: Radius.circular(lg),
    bottomRight: Radius.circular(lg),
  );
}

// ─── ELEVATION (GLASS BLUR LEVELS) ───────────────────────────────────────────
// Controls the blur strength of BackdropFilter in GlassContainer.
// Higher elevation = more visual separation from background.
class AppElevation {
  AppElevation._();

  /// Level 1 — subtle glass (backgrounds, dimmed overlays)
  static const double l1 = 10.0;
  /// Level 2 — standard glass panel (default for cards)
  static const double l2 = 20.0;
  /// Level 3 — strong glass (modal overlays, focused cards)
  static const double l3 = 30.0;
  /// Level 4 — maximum glass (CCSS spec 40px for main panels)
  static const double l4 = 40.0;
}