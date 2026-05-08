// lib/core/theme/app_theme.dart
//
// ═══════════════════════════════════════════════════════════════════════════
//  LUMIÈRE — MATERIAL THEME SYSTEM v2
//
//  Configures Flutter's ThemeData so that EVERY Material widget
//  (AppBar, Card, Chip, TextField, SnackBar, etc.) automatically
//  uses the Lumière CCSS design system without any per-widget overrides.
//
//  WHAT THIS UPGRADES:
//  v1 — set colorScheme + scaffold background. Everything else was default.
//  v2 — overrides AppBar, Card, Chip, Divider, Icon, Snackbar, Input,
//       ListTile, ProgressIndicator, Tooltip, PageTransitions, Scrollbar.
//
//  HOW IT WORKS:
//  MaterialApp(theme: AppTheme.darkTheme) applies this globally.
//  Widgets that respect the theme (most Material3 widgets do) pick up
//  colors, typography, and shapes automatically.
// ═══════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_durations.dart';

class AppTheme {
  AppTheme._();

  // ─── ENTRY POINT ──────────────────────────────────────────────────────────
  /// The single dark theme for the entire Lumière app.
  /// Use: MaterialApp(theme: AppTheme.darkTheme)
  static ThemeData get darkTheme => _buildTheme();

  // ─── BUILDER ──────────────────────────────────────────────────────────────
  static ThemeData _buildTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      // ── Color Scheme ───────────────────────────────────────────────────────
      colorScheme: _colorScheme,

      // ── Global scaffold background ─────────────────────────────────────────
      scaffoldBackgroundColor: AppColors.background,

      // ── Base text theme (Inter via google_fonts) ───────────────────────────
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),

      // ── System UI overlay ──────────────────────────────────────────────────
      // Makes status bar transparent on Android so our background shows through
      appBarTheme: _appBarTheme,

      // ── Component themes ───────────────────────────────────────────────────
      cardTheme: _cardTheme,
      chipTheme: _chipTheme,
      dividerTheme: _dividerTheme,
      iconTheme: _iconTheme,
      listTileTheme: _listTileTheme,
      inputDecorationTheme: _inputDecorationTheme,
      snackBarTheme: _snackBarTheme,
      progressIndicatorTheme: _progressIndicatorTheme,
      scrollbarTheme: _scrollbarTheme,
      tooltipTheme: _tooltipTheme,
      bottomSheetTheme: _bottomSheetTheme,
      dialogTheme: _dialogTheme,

      // ── Page transitions ───────────────────────────────────────────────────
      // Note: GoRouter controls most transitions — this affects Navigator.push
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),

      // ── Tap / splash feedback ──────────────────────────────────────────────
      splashColor: AppColors.amberGlow15,
      highlightColor: AppColors.amberGlow10,
      splashFactory: InkRipple.splashFactory,

      // ── Visual density ─────────────────────────────────────────────────────
      // "comfortable" gives slightly more padding than compact — premium feel
      visualDensity: VisualDensity.comfortable,
    );
  }

  // ─── COLOR SCHEME ─────────────────────────────────────────────────────────
  static const ColorScheme _colorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.primary,
    onPrimary: AppColors.onPrimary,
    primaryContainer: AppColors.primaryContainer,
    onPrimaryContainer: AppColors.onPrimaryContainer,
    secondary: AppColors.secondary,
    onSecondary: AppColors.onSecondary,
    secondaryContainer: AppColors.secondaryContainer,
    onSecondaryContainer: AppColors.onSecondaryContainer,
    tertiary: Color(0xFFE4E1E0),
    onTertiary: Color(0xFF313030),
    tertiaryContainer: Color(0xFFC7C5C4),
    onTertiaryContainer: Color(0xFF525251),
    error: AppColors.error,
    onError: AppColors.onError,
    errorContainer: AppColors.errorContainer,
    onErrorContainer: AppColors.onErrorContainer,
    surface: AppColors.surface,
    onSurface: AppColors.onSurface,
    onSurfaceVariant: AppColors.onSurfaceVariant,
    outline: AppColors.outline,
    outlineVariant: AppColors.outlineVariant,
    inverseSurface: AppColors.inverseSurface,
    onInverseSurface: AppColors.inverseOnSurface,
    inversePrimary: AppColors.inversePrimary,
    surfaceTint: AppColors.surfaceTint,
  );

  // ─── APP BAR ──────────────────────────────────────────────────────────────
  static const AppBarTheme _appBarTheme = AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    scrolledUnderElevation: 0,
    foregroundColor: AppColors.textPrimary,
    centerTitle: false, // Left-aligned title is more editorial
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: AppColors.surfaceContainerLowest,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  // ─── CARD ─────────────────────────────────────────────────────────────────
  // FIXED: Changed CardTheme to CardThemeData
  static final CardThemeData _cardTheme = CardThemeData(
    color: AppColors.surfaceContainer,
    surfaceTintColor: Colors.transparent, // Prevent M3 amber tinting on cards
    elevation: 0, // We handle shadows via BoxDecoration in GlassCard
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.rCard,
    ),
    clipBehavior: Clip.antiAlias,
    margin: const EdgeInsets.symmetric(
      horizontal: AppSpacing.screenH,
      vertical: AppSpacing.xs,
    ),
  );

  // ─── CHIP ─────────────────────────────────────────────────────────────────
  // Used for ingredient tags and filter chips
  static ChipThemeData get _chipTheme => ChipThemeData(
    backgroundColor: AppColors.surfaceContainerHigh,
    selectedColor: AppColors.withAlpha(AppColors.primaryContainer, 0.20),
    disabledColor: AppColors.surfaceContainerLow,
    labelStyle: GoogleFonts.inter(
      fontSize: 12,
      fontWeight: FontWeight.w600,
      color: AppColors.textSecondary,
    ),
    side: const BorderSide(color: AppColors.outlineVariant, width: 1),
    shape: RoundedRectangleBorder(borderRadius: AppRadius.rPill),
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.sm,
      vertical: AppSpacing.xxs,
    ),
  );

  // ─── DIVIDER ──────────────────────────────────────────────────────────────
  static const DividerThemeData _dividerTheme = DividerThemeData(
    color: AppColors.outlineVariant,
    thickness: 0.5,
    space: 1,
  );

  // ─── ICON ─────────────────────────────────────────────────────────────────
  static const IconThemeData _iconTheme = IconThemeData(
    color: AppColors.textSecondary,
    size: 24,
  );

  // ─── LIST TILE ────────────────────────────────────────────────────────────
  static const ListTileThemeData _listTileTheme = ListTileThemeData(
    contentPadding: EdgeInsets.symmetric(
      horizontal: AppSpacing.screenH,
      vertical: AppSpacing.xs,
    ),
    tileColor: Colors.transparent,
    textColor: AppColors.textPrimary,
    iconColor: AppColors.textSecondary,
    dense: false,
  );

  // ─── INPUT DECORATION ─────────────────────────────────────────────────────
  // Search field styling — glass panel with amber cursor
  static InputDecorationTheme get _inputDecorationTheme => InputDecorationTheme(
    filled: true,
    fillColor: AppColors.glassPanel,
    contentPadding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.sm,
    ),
    border: OutlineInputBorder(
      borderRadius: AppRadius.rPill,
      borderSide: const BorderSide(color: AppColors.glassBorder, width: 1),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: AppRadius.rPill,
      borderSide: const BorderSide(color: AppColors.glassBorder, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: AppRadius.rPill,
      borderSide: const BorderSide(color: AppColors.glassBorderActive, width: 1.5),
    ),
    hintStyle: GoogleFonts.inter(
      fontSize: 15,
      color: AppColors.textTertiary,
      fontWeight: FontWeight.w400,
    ),
    prefixIconColor: AppColors.textTertiary,
    suffixIconColor: AppColors.textTertiary,
  );

  // ─── SNACK BAR ────────────────────────────────────────────────────────────
  static SnackBarThemeData get _snackBarTheme => SnackBarThemeData(
    backgroundColor: AppColors.surfaceContainerHighest,
    contentTextStyle: GoogleFonts.inter(
      fontSize: 14,
      color: AppColors.textPrimary,
    ),
    shape: RoundedRectangleBorder(borderRadius: AppRadius.rMd),
    behavior: SnackBarBehavior.floating,
    elevation: 8,
  );

  // ─── PROGRESS INDICATOR ───────────────────────────────────────────────────
  static const ProgressIndicatorThemeData _progressIndicatorTheme =
      ProgressIndicatorThemeData(
    color: AppColors.primaryContainer,
    linearTrackColor: AppColors.surfaceContainerHigh,
    circularTrackColor: AppColors.surfaceContainerHigh,
  );

  // ─── SCROLLBAR ────────────────────────────────────────────────────────────
  static const ScrollbarThemeData _scrollbarTheme = ScrollbarThemeData(
    thumbColor: WidgetStatePropertyAll(AppColors.outlineVariant),
    radius: Radius.circular(AppRadius.pill),
    thickness: WidgetStatePropertyAll(3),
  );

  // ─── TOOLTIP ─────────────────────────────────────────────────────────────
  static TooltipThemeData get _tooltipTheme => TooltipThemeData(
    decoration: BoxDecoration(
      color: AppColors.surfaceContainerHighest,
      borderRadius: AppRadius.rSm,
    ),
    textStyle: GoogleFonts.inter(
      fontSize: 12,
      color: AppColors.textPrimary,
    ),
    waitDuration: AppDurations.medium,
  );

  // ─── BOTTOM SHEET ─────────────────────────────────────────────────────────
  static BottomSheetThemeData get _bottomSheetTheme => BottomSheetThemeData(
    backgroundColor: AppColors.surfaceContainerLow,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(borderRadius: AppRadius.rTopLg),
    elevation: 0,
    dragHandleColor: AppColors.outlineVariant,
    dragHandleSize: const Size(36, 4),
  );

  // ─── DIALOG ───────────────────────────────────────────────────────────────
  // FIXED: Changed DialogTheme to DialogThemeData
  static DialogThemeData get _dialogTheme => DialogThemeData(
    backgroundColor: AppColors.surfaceContainerLow,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(borderRadius: AppRadius.rXl),
    elevation: 0,
  );
}