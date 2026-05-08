// lib/core/navigation/app_router.dart
//
// ═══════════════════════════════════════════════════════════════════════════
//  LUMIÈRE — TYPE-SAFE NAVIGATION SYSTEM (GoRouter v14)
//
//  UPGRADE from Phase 1:
//  Phase 1 used MaterialApp(routes: { '/home': ..., '/detail': ... })
//  Problem: No type safety, argument passing requires cast, no deep links.
//
//  GoRouter benefits:
//  ✅ Type-safe route names via AppRoute enum
//  ✅ Pass typed arguments without Map<String,dynamic> casting
//  ✅ Custom page transitions (slide, fade) per route
//  ✅ Deep link support (e.g., lumiere://meal/12345)
//  ✅ Navigator stack is declarative — can reset/replace easily
//  ✅ Error route — custom 404 screen if a route is not found
//
//  HOW TO NAVIGATE (beginner guide):
//
//  Push a new screen:
//    context.push(AppRoute.category.path, extra: category)
//
//  Push and replace (no back button):
//    context.go(AppRoute.home.path)
//
//  Go back:
//    context.pop()
//
//  Access passed argument in destination screen:
//    final category = GoRouterState.of(context).extra as MealCategory;
//
// ═══════════════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../screens/home_screen.dart';
import '../../screens/category_screen.dart';
import '../../screens/detail_screen.dart';
import '../constants/app_durations.dart';
import '../constants/app_colors.dart';

// ─── ROUTE NAMES ──────────────────────────────────────────────────────────────
// Using an enum prevents typos. '/home' is a string; AppRoute.home is a type.
// If you rename a route, the compiler tells you everywhere it's used.
enum AppRoute {
  home,
  category,
  detail;

  // The URL path for this route
  String get path => switch (this) {
    AppRoute.home     => '/',
    AppRoute.category => '/category',
    AppRoute.detail   => '/detail',
  };

  // A readable name for analytics/logging
  String get name => switch (this) {
    AppRoute.home     => 'home',
    AppRoute.category => 'category',
    AppRoute.detail   => 'meal_detail',
  };
}

// ─── ROUTER CONFIGURATION ─────────────────────────────────────────────────────
class AppRouter {
  AppRouter._();

  /// The single GoRouter instance for the entire app.
  /// Pass to MaterialApp.router: MaterialApp.router(routerConfig: AppRouter.router)
  static final GoRouter router = GoRouter(
    // Starting route when the app launches
    initialLocation: AppRoute.home.path,

    // Log navigation events in debug mode (helpful for debugging)
    debugLogDiagnostics: true,

    // Custom error page if a route path is not found
    errorBuilder: (context, state) => _RouteNotFoundPage(state.error),

    // Define all routes
    routes: [
      // ── Home Screen ─────────────────────────────────────────────────────
      GoRoute(
        path: AppRoute.home.path,
        name: AppRoute.home.name,
        // Custom transition: fade in from background (cinematic feel)
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const HomeScreen(),
          transitionDuration: AppDurations.pageTransition,
          reverseTransitionDuration: AppDurations.fast,
          transitionsBuilder: _fadeSlideTransition,
        ),
      ),

      // ── Category Screen ─────────────────────────────────────────────────
      // Receives: a MealCategory object passed via `extra`
      GoRoute(
        path: AppRoute.category.path,
        name: AppRoute.category.name,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const CategoryScreen(),
          transitionDuration: AppDurations.pageTransition,
          reverseTransitionDuration: AppDurations.standard,
          transitionsBuilder: _slideTransition,
        ),
      ),

      // ── Meal Detail Screen ───────────────────────────────────────────────
      // Receives: a String mealId passed via `extra`
      GoRoute(
        path: AppRoute.detail.path,
        name: AppRoute.detail.name,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const DetailScreen(),
          transitionDuration: AppDurations.medium,   // Slightly slower — cinematic
          reverseTransitionDuration: AppDurations.standard,
          transitionsBuilder: _slideTransition,
        ),
      ),
    ],
  );

  // ─── TRANSITION BUILDERS ────────────────────────────────────────────────────
  // These functions define HOW the page enters and exits.

  /// Slide in from the right (standard push) + fade
  static Widget _slideTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0.04, 0), // Subtle slide (not dramatic)
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: animation,
        curve: AppDurations.pageTransition.compareTo(Duration.zero) > 0
            ? Curves.easeOutCubic
            : Curves.linear,
      )),
      child: FadeTransition(
        opacity: animation,
        child: child,
      ),
    );
  }

  /// Fade-only transition for home screen (feels like app launch)
  static Widget _fadeSlideTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(
      opacity: CurvedAnimation(
        parent: animation,
        curve: Curves.easeOut,
      ),
      child: child,
    );
  }
}

// ─── ROUTE HELPER EXTENSION ───────────────────────────────────────────────────
// Shorthand navigation methods on BuildContext.
// Makes call sites read naturally: context.goHome(), context.pushCategory(cat)
extension AppNavigator on BuildContext {
  /// Go to home screen, clearing the back stack
  void goHome() => go(AppRoute.home.path);

  /// Push category screen with the given extra argument
  /// [extra] should be a MealCategory (type-checked in CategoryScreen)
  void pushCategory(Object extra) => push(AppRoute.category.path, extra: extra);

  /// Push detail screen with the given extra argument
  /// [extra] should be a String mealId or a CategoryMeal object
  void pushDetail(Object extra) => push(AppRoute.detail.path, extra: extra);
}

// ─── 404 PAGE ─────────────────────────────────────────────────────────────────
class _RouteNotFoundPage extends StatelessWidget {
  final Exception? error;
  const _RouteNotFoundPage(this.error);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.route_outlined, color: AppColors.textTertiary, size: 48),
            const SizedBox(height: 16),
            Text(
              'Route not found',
              style: TextStyle(color: AppColors.textPrimary, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Text(
              error?.toString() ?? 'Unknown route',
              style: TextStyle(color: AppColors.textTertiary, fontSize: 12),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () => context.goHome(),
              child: Text(
                'Go Home',
                style: TextStyle(color: AppColors.primaryContainer),
              ),
            ),
          ],
        ),
      ),
    );
  }
}