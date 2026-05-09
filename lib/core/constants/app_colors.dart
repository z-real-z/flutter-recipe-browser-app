


import 'package:flutter/material.dart';

class AppColors {
  AppColors._();



  static const Color _black          = Color(0xFF000000);
  static const Color _neutral6       = Color(0xFF0E0E0E);
  static const Color _neutral10      = Color(0xFF131313); 
  static const Color _neutral12      = Color(0xFF1B1B1B);
  static const Color _neutral15      = Color(0xFF1F1F1F);
  static const Color _neutral18      = Color(0xFF2A2A2A);
  static const Color _neutral22      = Color(0xFF353535);
  static const Color _neutral24      = Color(0xFF393939);
  static const Color _neutral60      = Color(0xFF9E8E7C);
  static const Color _neutral80      = Color(0xFFD6C4B0);
  static const Color _neutral95      = Color(0xFFE2E2E2);
  static const Color _neutral99      = Color(0xFFF5F1ED);

  static const Color _amber30        = Color(0xFF291800);
  static const Color _amber40        = Color(0xFF452B00);
  static const Color _amber55        = Color(0xFF633F00);
  static const Color _amber65        = Color(0xFF714A00);
  static const Color _amber70        = Color(0xFF825500);
  static const Color _amber80        = Color(0xFFFFB84D); 
  static const Color _amber85        = Color(0xFFFFB951);
  static const Color _amber90        = Color(0xFFFFDCB0);
  static const Color _amber95        = Color(0xFFFFDDB3);

  static const Color _red10          = Color(0xFF690005);
  static const Color _red30          = Color(0xFF93000A);
  static const Color _red80          = Color(0xFFFFB4AB);
  static const Color _red90          = Color(0xFFFFDAD6);



  
  static const Color background              = _neutral10;
  static const Color surface                 = _neutral10;
  static const Color surfaceDim              = _neutral10;
  static const Color surfaceBright           = _neutral24;
  static const Color surfaceContainerLowest  = _neutral6;
  static const Color surfaceContainerLow     = _neutral12;
  static const Color surfaceContainer        = _neutral15;
  static const Color surfaceContainerHigh    = _neutral18;
  static const Color surfaceContainerHighest = _neutral22;


  static const Color textPrimary             = _neutral95;
  
  static const Color textSecondary           = _neutral80;
  
  static const Color textTertiary            = _neutral60;
  
  static const Color onSurface              = _neutral95;
  static const Color onSurfaceVariant       = _neutral80;
  static const Color inverseSurface         = _neutral95;
  static const Color inverseOnSurface       = _neutral22;


  static const Color primary                 = _amber90;
  static const Color onPrimary               = _amber40;
  
  static const Color primaryContainer        = _amber80;
  static const Color onPrimaryContainer      = _amber65;
  static const Color inversePrimary          = _amber70;
  
  static const Color primaryGlow             = _amber85;
  
  static const Color primarySubtle           = _amber95;

  
  static const Color outline                 = _neutral60;
  static const Color outlineVariant          = Color(0xFF514536);

  
  static const Color error                   = _red80;
  static const Color onError                 = _red10;
  static const Color errorContainer          = _red30;
  static const Color onErrorContainer        = _red90;

  
  static const Color surfaceTint             = _amber85;

  
  static const Color secondary               = Color(0xFFC6C6C7);
  static const Color onSecondary             = Color(0xFF2F3131);
  static const Color secondaryContainer      = Color(0xFF454747);
  static const Color onSecondaryContainer    = Color(0xFFB4B5B5);


  

  
  static const Color glassPanel              = Color(0x661E1E1E);
  
  static const Color glassPanelAmber         = Color(0x40261A08);
  
  static const Color glassBorder             = Color(0x26FFB951); 
  
  static const Color glassBorderActive       = Color(0x4DFFB951); 
  
  static const Color glassHighlight          = Color(0x0DFFFFFF); 
  static const Color glassHighlightStrong    = Color(0x1AFFFFFF); 


  static const Color amberGlow10             = Color(0x1AFFB951);
  static const Color amberGlow15             = Color(0x26FFB951);
  static const Color amberGlow20             = Color(0x33FFB951);
  static const Color amberGlow25             = Color(0x40FFB951);
  static const Color amberGlow30             = Color(0x4DFFB951);
  static const Color amberGlow40             = Color(0x66FFB951);

  static const Color whiteGlow05             = Color(0x0DFFFFFF);
  static const Color whiteGlow10             = Color(0x1AFFFFFF);




  static Color withAlpha(Color color, double opacity) =>
      color.withValues(alpha: opacity);

  
  static BoxShadow amberBoxShadow({
    double opacity = 0.20,
    double blurRadius = 20,
    double spreadRadius = -2,
    Offset offset = Offset.zero,
  }) =>
      BoxShadow(
        color: withAlpha(_amber80, opacity),
        blurRadius: blurRadius,
        spreadRadius: spreadRadius,
        offset: offset,
      );

  
  static BoxShadow elevationShadow({
    double opacity = 0.50,
    double blurRadius = 40,
    double spreadRadius = -5,
    Offset offset = const Offset(0, 20),
  }) =>
      BoxShadow(
        color: withAlpha(_black, opacity),
        blurRadius: blurRadius,
        spreadRadius: spreadRadius,
        offset: offset,
      );
}