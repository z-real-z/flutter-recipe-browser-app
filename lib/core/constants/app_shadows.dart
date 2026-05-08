// lib/core/constants/app_shadows.dart
//
// ═══════════════════════════════════════════════════════════════════════════
//  LUMIÈRE — SHADOW & GLOW SYSTEM
//
//  In the CCSS design, shadows are NOT black.
//  They are diffused "environmental occlusion" shadows that take on the
//  color of the background light (deep AMOLED dark, with amber tinting
//  on active/focused elements).
//
//  Hierarchy:
//    Level 1 (flat)    — no shadow, background-level elements
//    Level 2 (raised)  — subtle shadow, default cards and panels
//    Level 3 (floating) — deeper shadow, active/hovered cards
//    Level 4 (modal)   — maximum shadow, modals and bottom sheets
//    GLOW              — amber glow for active states, buttons, CTAs
//
//  USAGE:
//    BoxDecoration(boxShadow: AppShadows.card)
//    BoxDecoration(boxShadow: AppShadows.cardHover)
//    BoxDecoration(boxShadow: AppShadows.amberGlow)
// ═══════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppShadows {
  AppShadows._();

  // ─── ELEVATION SHADOWS ──────────────────────────────────────────────────────
  // Dark environmental occlusion shadows — no color, just depth.

  /// Level 2 — Default card elevation
  /// Subtle lift from the background surface.
  static List<BoxShadow> get card => [
    BoxShadow(
      color: AppColors.withAlpha(Colors.black, 0.45),
      blurRadius: 24,
      spreadRadius: -4,
      offset: const Offset(0, 12),
    ),
    BoxShadow(
      color: AppColors.withAlpha(Colors.black, 0.20),
      blurRadius: 8,
      spreadRadius: -2,
      offset: const Offset(0, 4),
    ),
  ];

  /// Level 3 — Hovered / active card elevation
  /// Deeper shadow to indicate the card has been lifted by the user's touch.
  static List<BoxShadow> get cardHover => [
    BoxShadow(
      color: AppColors.withAlpha(Colors.black, 0.60),
      blurRadius: 40,
      spreadRadius: -6,
      offset: const Offset(0, 20),
    ),
    BoxShadow(
      color: AppColors.withAlpha(Colors.black, 0.30),
      blurRadius: 12,
      spreadRadius: -2,
      offset: const Offset(0, 8),
    ),
  ];

  /// Level 4 — Modal / sheet elevation
  /// Maximum depth for elements floating above the entire UI.
  static List<BoxShadow> get modal => [
    BoxShadow(
      color: AppColors.withAlpha(Colors.black, 0.70),
      blurRadius: 60,
      spreadRadius: -8,
      offset: const Offset(0, 30),
    ),
    BoxShadow(
      color: AppColors.withAlpha(Colors.black, 0.40),
      blurRadius: 20,
      spreadRadius: -4,
      offset: const Offset(0, 10),
    ),
  ];

  // ─── AMBER GLOW ─────────────────────────────────────────────────────────────
  // The signature glow of the CCSS design system.
  // Used on active buttons, selected cards, CTAs.

  /// Standard amber glow — buttons and active states
  static List<BoxShadow> get amberGlow => [
    BoxShadow(
      color: AppColors.amberGlow20,
      blurRadius: 20,
      spreadRadius: -2,
      offset: Offset.zero,
    ),
  ];

  /// Strong amber glow — primary CTA buttons
  static List<BoxShadow> get amberGlowStrong => [
    BoxShadow(
      color: AppColors.amberGlow30,
      blurRadius: 30,
      spreadRadius: -2,
      offset: Offset.zero,
    ),
    BoxShadow(
      color: AppColors.amberGlow15,
      blurRadius: 60,
      spreadRadius: -4,
      offset: Offset.zero,
    ),
  ];

  /// Subtle amber glow — selected list items, focused inputs
  static List<BoxShadow> get amberGlowSubtle => [
    BoxShadow(
      color: AppColors.amberGlow10,
      blurRadius: 12,
      spreadRadius: -2,
      offset: Offset.zero,
    ),
  ];

  // ─── COMBINED (elevation + glow) ────────────────────────────────────────────
  // For active/selected cards that should both float AND glow.

  /// Card + amber glow — selected/active card state
  static List<BoxShadow> get cardActive => [
    ...card,
    ...amberGlowSubtle,
  ];

  // ─── ERROR GLOW ─────────────────────────────────────────────────────────────
  /// Red tint glow — used on error state containers
  static List<BoxShadow> get errorGlow => [
    BoxShadow(
      color: AppColors.withAlpha(AppColors.error, 0.15),
      blurRadius: 16,
      spreadRadius: -2,
      offset: Offset.zero,
    ),
  ];
}