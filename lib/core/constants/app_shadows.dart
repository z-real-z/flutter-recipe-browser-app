


import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppShadows {
  AppShadows._();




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



  
  static List<BoxShadow> get amberGlow => [
    BoxShadow(
      color: AppColors.amberGlow20,
      blurRadius: 20,
      spreadRadius: -2,
      offset: Offset.zero,
    ),
  ];

  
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

  
  static List<BoxShadow> get amberGlowSubtle => [
    BoxShadow(
      color: AppColors.amberGlow10,
      blurRadius: 12,
      spreadRadius: -2,
      offset: Offset.zero,
    ),
  ];



  
  static List<BoxShadow> get cardActive => [
    ...card,
    ...amberGlowSubtle,
  ];


  static List<BoxShadow> get errorGlow => [
    BoxShadow(
      color: AppColors.withAlpha(AppColors.error, 0.15),
      blurRadius: 16,
      spreadRadius: -2,
      offset: Offset.zero,
    ),
  ];
}