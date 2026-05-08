

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'core/theme/app_theme.dart';
import 'core/navigation/app_router.dart';

class LumiereApp extends StatelessWidget {
  const LumiereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      // ── App Identity ──────────────────────────────────────────────────────
      title: 'Lumière',
      debugShowCheckedModeBanner: false,

      // ── Theme ─────────────────────────────────────────────────────────────
      // Single dark theme — Lumière is AMOLED-dark by design.
    
      themeMode: ThemeMode.dark,

      // ── Router ────────────────────────────────────────────────────────────
      routerConfig: AppRouter.router,
    );
  }
}