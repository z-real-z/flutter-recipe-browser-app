


import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();


  static TextStyle get displayXl => _inter(
    size: 56, weight: FontWeight.w800,
    spacing: -2.8, height: 1.0,
    color: AppColors.textPrimary,
  );

  
  static TextStyle get displayLg => _inter(
    size: 48, weight: FontWeight.w700,
    spacing: -2.4, height: 1.05,
    color: AppColors.textPrimary,
  );


  static TextStyle get headlineXl => _inter(
    size: 40, weight: FontWeight.w700,
    spacing: -1.6, height: 1.1,
    color: AppColors.textPrimary,
  );

  
  static TextStyle get headlineLg => _inter(
    size: 28, weight: FontWeight.w600,
    spacing: -0.84, height: 1.2,
    color: AppColors.textPrimary,
  );

  
  static TextStyle get headlineMd => _inter(
    size: 22, weight: FontWeight.w600,
    spacing: -0.44, height: 1.25,
    color: AppColors.textPrimary,
  );

  
  static TextStyle get headlineSm => _inter(
    size: 18, weight: FontWeight.w600,
    spacing: -0.27, height: 1.3,
    color: AppColors.textPrimary,
  );


  static TextStyle get bodyLg => _inter(
    size: 18, weight: FontWeight.w400,
    spacing: 0, height: 1.7,
    color: AppColors.textSecondary,
  );

  
  static TextStyle get bodyMd => _inter(
    size: 16, weight: FontWeight.w400,
    spacing: 0, height: 1.6,
    color: AppColors.textSecondary,
  );

  
  static TextStyle get bodySm => _inter(
    size: 14, weight: FontWeight.w400,
    spacing: 0, height: 1.55,
    color: AppColors.textSecondary,
  );


  static TextStyle get labelLg => _inter(
    size: 14, weight: FontWeight.w600,
    spacing: 0, height: 1.2,
    color: AppColors.textPrimary,
  );


  static TextStyle get labelMd => _inter(
    size: 12, weight: FontWeight.w700,
    spacing: 1.2, height: 1.0,  
    color: AppColors.textSecondary,
  );

  
  static TextStyle get labelSm => _inter(
    size: 11, weight: FontWeight.w500,
    spacing: 0.55, height: 1.0,
    color: AppColors.textTertiary,
  );


  static TextStyle get statLg => _inter(
    size: 32, weight: FontWeight.w300,
    spacing: -0.64, height: 1.0,
    color: AppColors.primary,
  );


  static TextStyle get labelMdAmber => labelMd.copyWith(
    color: AppColors.primaryContainer,
  );

  
  static TextStyle get headlineMdAmber => headlineMd.copyWith(
    color: AppColors.primaryContainer,
  );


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



extension TextStyleX on TextStyle {
  
  TextStyle get amber   => copyWith(color: AppColors.primaryContainer);

  
  TextStyle get primary  => copyWith(color: AppColors.textPrimary);

  
  TextStyle get secondary => copyWith(color: AppColors.textSecondary);

  
  TextStyle get tertiary  => copyWith(color: AppColors.textTertiary);

  
  TextStyle get error    => copyWith(color: AppColors.error);

  
  TextStyle withSize(double size) => copyWith(fontSize: size);

  
  TextStyle withWeight(FontWeight w) => copyWith(fontWeight: w);

  
  TextStyle withColor(Color c) => copyWith(color: c);

  
  TextStyle withSpacing(double ls) => copyWith(letterSpacing: ls);

  
  TextStyle get bold => copyWith(fontWeight: FontWeight.w700);

  
  TextStyle get semiBold => copyWith(fontWeight: FontWeight.w600);

  
  TextStyle get light => copyWith(fontWeight: FontWeight.w300);
}