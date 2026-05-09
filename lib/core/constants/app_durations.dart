


import 'package:flutter/material.dart';


class AppDurations {
  AppDurations._();


  static const Duration micro    = Duration(milliseconds: 80);
  
  static const Duration instant  = Duration(milliseconds: 120);


  static const Duration fast     = Duration(milliseconds: 200);
  
  static const Duration quick    = Duration(milliseconds: 250);


  static const Duration standard = Duration(milliseconds: 300);
  
  static const Duration moderate = Duration(milliseconds: 350);


  static const Duration medium   = Duration(milliseconds: 400);
  
  static const Duration slow     = Duration(milliseconds: 500);
  
  static const Duration deliberate = Duration(milliseconds: 600);


  static const Duration ambient  = Duration(milliseconds: 800);
  
  static const Duration loading  = Duration(milliseconds: 1200);
  
  static const Duration shimmer  = Duration(milliseconds: 1600);
  
  static const Duration breath   = Duration(milliseconds: 2400);


  static const Duration staggerItem = Duration(milliseconds: 60);
  
  static const Duration staggerGroup = Duration(milliseconds: 100);


  static const Duration pageTransition = Duration(milliseconds: 350);
}


class AppCurves {
  AppCurves._();


  static const Curve standard      = Curves.easeOutCubic;


  static const Curve enter         = Curves.easeOutQuart;
  
  static const Curve enterSpring   = Curves.elasticOut;
  
  static const Curve enterBounce   = Curves.easeOutBack;


  static const Curve exit          = Curves.easeInCubic;
  
  static const Curve exitSharp     = Curves.easeInQuart;


  static const Curve pulse         = Curves.easeInOut;
  
  static const Curve breathe       = Curves.easeInOutSine;


  static const Curve gesture       = Curves.easeOut;
  
  static const Curve pressDown     = Curves.easeInCubic;
  
  static const Curve pressUp       = Curves.easeOutBack;


  static const Curve pageSlide     = Curves.easeInOutCubic;
  
  static const Curve pageFade      = Curves.easeOut;
}