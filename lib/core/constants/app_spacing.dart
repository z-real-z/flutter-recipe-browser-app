


import 'package:flutter/material.dart';


class AppSpacing {
  AppSpacing._();


  static const double unit = 8.0;


  static const double xxs  = 4.0;
  
  static const double xs   = 8.0;
  
  static const double sm   = 12.0;
  
  static const double md   = 16.0;
  
  static const double lg   = 20.0;
  
  static const double xl   = 24.0;
  
  static const double xxl  = 32.0;
  
  static const double xxxl = 40.0;
  
  static const double huge = 56.0;
  
  static const double jumbo = 80.0;


  static const double screenH = 20.0;
  
  static const double screenV = 16.0;
  
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: screenH,
    vertical: screenV,
  );
  
  static const EdgeInsets screenHPadding = EdgeInsets.symmetric(
    horizontal: screenH,
  );


  static const EdgeInsets glassPadding = EdgeInsets.all(xl);
  
  static const EdgeInsets glassCompact = EdgeInsets.all(md);

  
  static const EdgeInsets cardPadding = EdgeInsets.all(lg);
  static const EdgeInsets cardPaddingH = EdgeInsets.symmetric(horizontal: lg);
  static const EdgeInsets cardPaddingV = EdgeInsets.symmetric(vertical: lg);

  
  static const EdgeInsets listItemPadding = EdgeInsets.symmetric(
    horizontal: screenH,
    vertical: sm,
  );
}


class AppRadius {
  AppRadius._();

  
  static const double xs    = 4.0;
  
  static const double sm    = 8.0;
  
  static const double md    = 12.0;
  
  static const double card  = 16.0;
  
  static const double lg    = 20.0;
  
  static const double xl    = 24.0;
  
  static const double xxl   = 32.0;
  
  static const double pill  = 999.0;

  
  static BorderRadius get rXs    => BorderRadius.circular(xs);
  static BorderRadius get rSm    => BorderRadius.circular(sm);
  static BorderRadius get rMd    => BorderRadius.circular(md);
  static BorderRadius get rCard  => BorderRadius.circular(card);
  static BorderRadius get rLg    => BorderRadius.circular(lg);
  static BorderRadius get rXl    => BorderRadius.circular(xl);
  static BorderRadius get rPill  => BorderRadius.circular(pill);

  
  static BorderRadius get rTopLg => const BorderRadius.only(
    topLeft: Radius.circular(lg),
    topRight: Radius.circular(lg),
  );

  
  static BorderRadius get rBottomLg => const BorderRadius.only(
    bottomLeft: Radius.circular(lg),
    bottomRight: Radius.circular(lg),
  );
}


class AppElevation {
  AppElevation._();

  
  static const double l1 = 10.0;
  
  static const double l2 = 20.0;
  
  static const double l3 = 30.0;
  
  static const double l4 = 40.0;
}