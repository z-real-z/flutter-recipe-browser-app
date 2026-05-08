// lib/core/constants/app_durations.dart
//
// ═══════════════════════════════════════════════════════════════════════════
//  LUMIÈRE — ANIMATION DURATION & CURVE CONSTANTS
//
//  Every animation in the app should reference this file.
//  Consistent timing is what separates "polished" from "janky".
//
//  DESIGN PHILOSOPHY (Apple HIG + Material Motion):
//  - Micro interactions:   50–150ms  (button press, icon state change)
//  - UI transitions:       200–350ms (page slide, panel expand)
//  - Emphasis animations:  400–600ms (hero entry, attention capture)
//  - Atmospheric:          800ms+    (ambient pulse, shimmer waves)
//
//  USAGE:
//    AnimatedContainer(duration: AppDurations.fast, curve: AppCurves.standard)
//    controller = AnimationController(vsync: this, duration: AppDurations.medium)
// ═══════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

// ─── DURATION CONSTANTS ───────────────────────────────────────────────────────
class AppDurations {
  AppDurations._();

  // ── Micro interactions ───────────────────────────────────────────────────
  /// 80ms — button press scale, icon tap response
  static const Duration micro    = Duration(milliseconds: 80);
  /// 120ms — hover state transitions, color changes
  static const Duration instant  = Duration(milliseconds: 120);

  // ── Fast transitions ─────────────────────────────────────────────────────
  /// 200ms — tooltip appear, small badge pop, chip toggle
  static const Duration fast     = Duration(milliseconds: 200);
  /// 250ms — modal backdrop dim, snackbar slide-in
  static const Duration quick    = Duration(milliseconds: 250);

  // ── Standard transitions ──────────────────────────────────────────────────
  /// 300ms — standard page element entrance (fade, slide)
  static const Duration standard = Duration(milliseconds: 300);
  /// 350ms — panel expand/collapse, card flip
  static const Duration moderate = Duration(milliseconds: 350);

  // ── Emphasis animations ───────────────────────────────────────────────────
  /// 400ms — screen-level transitions (push/pop route)
  static const Duration medium   = Duration(milliseconds: 400);
  /// 500ms — hero animation, detail screen entry
  static const Duration slow     = Duration(milliseconds: 500);
  /// 600ms — large element reveal, stagger sequence completion
  static const Duration deliberate = Duration(milliseconds: 600);

  // ── Atmospheric / ambient ─────────────────────────────────────────────────
  /// 800ms — ambient glow pulse, subtle background motion
  static const Duration ambient  = Duration(milliseconds: 800);
  /// 1200ms — loading indicator rotation cycle
  static const Duration loading  = Duration(milliseconds: 1200);
  /// 1600ms — shimmer sweep animation (one full pass)
  static const Duration shimmer  = Duration(milliseconds: 1600);
  /// 2400ms — very slow atmospheric pulse (breathing effect)
  static const Duration breath   = Duration(milliseconds: 2400);

  // ── Stagger helpers ───────────────────────────────────────────────────────
  /// Delay between items in a stagger list animation — 60ms
  static const Duration staggerItem = Duration(milliseconds: 60);
  /// Delay between sections in a stagger group animation — 100ms
  static const Duration staggerGroup = Duration(milliseconds: 100);

  // ── Page transition preset ────────────────────────────────────────────────
  /// GoRouter page transition duration
  static const Duration pageTransition = Duration(milliseconds: 350);
}

// ─── ANIMATION CURVES ─────────────────────────────────────────────────────────
// Custom named curves for the Lumière motion language.
// Prefer these over raw Curves.easeIn etc. for semantic clarity.
class AppCurves {
  AppCurves._();

  // ── Standard motion (most transitions) ───────────────────────────────────
  /// The default curve for most UI transitions — slightly decelerated entry
  static const Curve standard      = Curves.easeOutCubic;

  // ── Entrance (elements appearing) ────────────────────────────────────────
  /// Decelerated — elements enter fast, settle into place gently
  static const Curve enter         = Curves.easeOutQuart;
  /// Spring-like entrance for hero elements
  static const Curve enterSpring   = Curves.elasticOut;
  /// Gentle entrance with slight overshoot (cards, modals)
  static const Curve enterBounce   = Curves.easeOutBack;

  // ── Exit (elements leaving) ───────────────────────────────────────────────
  /// Accelerated — elements leave quickly to avoid lingering
  static const Curve exit          = Curves.easeInCubic;
  /// Very sharp exit (dismissals, urgent changes)
  static const Curve exitSharp     = Curves.easeInQuart;

  // ── Emphasis ──────────────────────────────────────────────────────────────
  /// Symmetrical ease for pulsing, glowing effects
  static const Curve pulse         = Curves.easeInOut;
  /// Smooth sine for ambient breathing/floating animations
  static const Curve breathe       = Curves.easeInOutSine;

  // ── Interactive (responding to gestures) ─────────────────────────────────
  /// Very fast — used for gesture-driven animations that feel immediate
  static const Curve gesture       = Curves.easeOut;
  /// Button press scale-down — should feel physical and responsive
  static const Curve pressDown     = Curves.easeInCubic;
  /// Button press release — bouncy, satisfying
  static const Curve pressUp       = Curves.easeOutBack;

  // ── Page transitions ──────────────────────────────────────────────────────
  /// The preferred curve for GoRouter slide transitions
  static const Curve pageSlide     = Curves.easeInOutCubic;
  /// Fade transitions (modal overlays)
  static const Curve pageFade      = Curves.easeOut;
}