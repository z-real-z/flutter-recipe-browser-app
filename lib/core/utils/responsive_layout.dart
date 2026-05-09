


import 'package:flutter/material.dart';


class AppBreakpoints {
  AppBreakpoints._();

  
  static const double mobile  = 600;
  
  static const double tablet  = 900;
  
}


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


  int get categoryGridColumns   => isTablet ? 3 : 2;
  
  int get ingredientGridColumns => isTablet ? 4 : 3;


  double get screenPadding => isTablet ? 32 : 20;


  double get categoryCardImageHeight => isTablet ? 180 : 140;
  
  double get detailHeroHeight => isTablet ? 420 : 300;


  double get headlineScale => isTablet ? 1.15 : 1.0;
}


class ResponsiveLayout {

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


class ResponsiveLayoutBuilder extends StatelessWidget {
  
  final WidgetBuilder mobile;
  
  final WidgetBuilder? tablet;
  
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


extension ResponsiveX on BuildContext {
  
  ScreenData get screen        => ResponsiveLayout.of(this);

  
  bool get isPhone             => screen.isPhone;

  
  bool get isTablet            => screen.isTablet;

  
  bool get isDesktop           => screen.isDesktop;

  
  double get screenWidth       => MediaQuery.sizeOf(this).width;

  
  double get screenHeight      => MediaQuery.sizeOf(this).height;

  
  double get topPadding        => MediaQuery.paddingOf(this).top;

  
  double get bottomPadding     => MediaQuery.paddingOf(this).bottom;
}