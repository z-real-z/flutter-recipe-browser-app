// lib/core/utils/responsive_layout.dart
//
// ═══════════════════════════════════════════════════════════════════════════
//  LUMIÈRE — RESPONSIVE LAYOUT SYSTEM
//
//  Mobile-first responsive utilities. The app is primarily a phone app,
//  but we support tablets for better App Store ratings (iPads, large Android).
//
//  BREAKPOINTS (Flutter community standard):
//    Mobile:  < 600px  (phones — primary target)
//    Tablet:  600–900px (small tablets, large phones landscape)
//    Desktop: > 900px  (tablets in landscape, Chrome OS, web)
//
//  USAGE:
//    // In build():
//    final layout = ResponsiveLayout.of(context);
//    int columns = layout.isTablet ? 3 : 2;
//
//    // Widget wrapper:
//    ResponsiveLayoutBuilder(
//      mobile: (ctx) => MobileLayout(),
//      tablet: (ctx) => TabletLayout(),
//    )
//
//    // Quick helpers:
//    context.isPhone    → true if width < 600
//    context.isTablet   → true if width >= 600
//    context.screenWidth  → MediaQuery width
// ═══════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

// ─── BREAKPOINTS ──────────────────────────────────────────────────────────────
class AppBreakpoints {
  AppBreakpoints._();

  /// Upper bound of mobile — phones in portrait
  static const double mobile  = 600;
  /// Upper bound of tablet — small tablets, phones landscape
  static const double tablet  = 900;
  // Desktop = anything above 900px (rare for this app but handled)
}

// ─── SCREEN SIZE DATA ─────────────────────────────────────────────────────────
/// Computed responsive data for the current screen.
/// Access via ResponsiveLayout.of(context).
class ScreenData {
  final double width;
  final double height;
  final bool isPhone;
  final bool isTablet;
  final bool isDesktop;

  const ScreenData({
    required this.width,
    required this.height,
    required this.isPhone,
    required this.isTablet,
    required this.isDesktop,
  });

  // ── Grid columns ──────────────────────────────────────────────────────────
  /// Number of columns for category grid (2 on phone, 3 on tablet)
  int get categoryGridColumns   => isTablet ? 3 : 2;
  /// Number of columns for ingredient chip grid
  int get ingredientGridColumns => isTablet ? 4 : 3;

  // ── Horizontal padding ────────────────────────────────────────────────────
  /// Screen horizontal padding — more generous on tablets
  double get screenPadding => isTablet ? 32 : 20;

  // ── Image heights ─────────────────────────────────────────────────────────
  /// Category card image height
  double get categoryCardImageHeight => isTablet ? 180 : 140;
  /// Hero image height on the detail screen
  double get detailHeroHeight => isTablet ? 420 : 300;

  // ── Font scale ────────────────────────────────────────────────────────────
  /// Scale factor for headline fonts on larger screens
  double get headlineScale => isTablet ? 1.15 : 1.0;
}

// ─── RESPONSIVE LAYOUT PROVIDER ───────────────────────────────────────────────
class ResponsiveLayout {
  /// Computes and returns [ScreenData] for the given [context].
  /// Call this inside build() — it re-runs when screen size changes.
  static ScreenData of(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return ScreenData(
      width: size.width,
      height: size.height,
      isPhone:   size.width < AppBreakpoints.mobile,
      isTablet:  size.width >= AppBreakpoints.mobile && size.width < AppBreakpoints.tablet,
      isDesktop: size.width >= AppBreakpoints.tablet,
    );
  }
}

// ─── RESPONSIVE BUILDER WIDGET ────────────────────────────────────────────────
/// Renders a different widget tree based on screen size.
/// Use when the layout difference is significant (e.g. a sidebar on tablet).
/// For minor differences (column count, padding), use ScreenData directly.
class ResponsiveLayoutBuilder extends StatelessWidget {
  /// Widget to show on phones (width < 600)
  final WidgetBuilder mobile;
  /// Widget to show on tablets (width 600–900). Falls back to [mobile] if null.
  final WidgetBuilder? tablet;
  /// Widget to show on desktop (width > 900). Falls back to [tablet] if null.
  final WidgetBuilder? desktop;

  const ResponsiveLayoutBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    final data = ResponsiveLayout.of(context);
    if (data.isDesktop && desktop != null) return desktop!(context);
    if (data.isTablet && tablet != null) return tablet!(context);
    return mobile(context);
  }
}

// ─── CONTEXT EXTENSIONS ───────────────────────────────────────────────────────
/// Quick-access responsive helpers directly on BuildContext.
extension ResponsiveX on BuildContext {
  /// [ScreenData] for the current context
  ScreenData get screen        => ResponsiveLayout.of(this);

  /// True if the screen is a phone (< 600px)
  bool get isPhone             => screen.isPhone;

  /// True if the screen is a tablet (600–900px)
  bool get isTablet            => screen.isTablet;

  /// True if the screen is a desktop (> 900px)
  bool get isDesktop           => screen.isDesktop;

  /// Screen pixel width
  double get screenWidth       => MediaQuery.sizeOf(this).width;

  /// Screen pixel height
  double get screenHeight      => MediaQuery.sizeOf(this).height;

  /// Safe area top padding (status bar + notch)
  double get topPadding        => MediaQuery.paddingOf(this).top;

  /// Safe area bottom padding (home indicator / navigation bar)
  double get bottomPadding     => MediaQuery.paddingOf(this).bottom;
}