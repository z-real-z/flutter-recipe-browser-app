


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';
import '../constants/app_durations.dart';

class AppTheme {
  AppTheme._();


  static ThemeData get darkTheme => _buildTheme();

  
  static ThemeData _buildTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      
      colorScheme: _colorScheme,

      
      scaffoldBackgroundColor: AppColors.background,

      
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),


      appBarTheme: _appBarTheme,

      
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


      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),

      
      splashColor: AppColors.amberGlow15,
      highlightColor: AppColors.amberGlow10,
      splashFactory: InkRipple.splashFactory,


      visualDensity: VisualDensity.comfortable,
    );
  }

  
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

  
  static const AppBarTheme _appBarTheme = AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    scrolledUnderElevation: 0,
    foregroundColor: AppColors.textPrimary,
    centerTitle: false, 
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: AppColors.surfaceContainerLowest,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );


  static final CardThemeData _cardTheme = CardThemeData(
    color: AppColors.surfaceContainer,
    surfaceTintColor: Colors.transparent, 
    elevation: 0, 
    shape: RoundedRectangleBorder(
      borderRadius: AppRadius.rCard,
    ),
    clipBehavior: Clip.antiAlias,
    margin: const EdgeInsets.symmetric(
      horizontal: AppSpacing.screenH,
      vertical: AppSpacing.xs,
    ),
  );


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

  
  static const DividerThemeData _dividerTheme = DividerThemeData(
    color: AppColors.outlineVariant,
    thickness: 0.5,
    space: 1,
  );

  
  static const IconThemeData _iconTheme = IconThemeData(
    color: AppColors.textSecondary,
    size: 24,
  );

  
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

  
  static const ProgressIndicatorThemeData _progressIndicatorTheme =
      ProgressIndicatorThemeData(
    color: AppColors.primaryContainer,
    linearTrackColor: AppColors.surfaceContainerHigh,
    circularTrackColor: AppColors.surfaceContainerHigh,
  );

  
  static const ScrollbarThemeData _scrollbarTheme = ScrollbarThemeData(
    thumbColor: WidgetStatePropertyAll(AppColors.outlineVariant),
    radius: Radius.circular(AppRadius.pill),
    thickness: WidgetStatePropertyAll(3),
  );

  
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

  
  static BottomSheetThemeData get _bottomSheetTheme => BottomSheetThemeData(
    backgroundColor: AppColors.surfaceContainerLow,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(borderRadius: AppRadius.rTopLg),
    elevation: 0,
    dragHandleColor: AppColors.outlineVariant,
    dragHandleSize: const Size(36, 4),
  );


  static DialogThemeData get _dialogTheme => DialogThemeData(
    backgroundColor: AppColors.surfaceContainerLow,
    surfaceTintColor: Colors.transparent,
    shape: RoundedRectangleBorder(borderRadius: AppRadius.rXl),
    elevation: 0,
  );
}