
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// The single root app widget (uses go_router + AppTheme)
import 'app.dart';

// ─── MAIN ─────────────────────────────────────────────────────────────────────

void main() {
  // Must be called before any platform-channel work (e.g. orientation lock).
  WidgetsFlutterBinding.ensureInitialized();

  // Lock to portrait — most recipe apps are portrait-first.
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Transparent status bar so our dark background shows through.
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: Color(0xFF000000),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const LumiereApp());
}