


import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../screens/home_screen.dart';
import '../../screens/category_screen.dart';
import '../../screens/detail_screen.dart';
import '../constants/app_durations.dart';
import '../constants/app_colors.dart';


enum AppRoute {
  home,
  category,
  detail;

  
  String get path => switch (this) {
    AppRoute.home     => '/',
    AppRoute.category => '/category',
    AppRoute.detail   => '/detail',
  };

  
  String get name => switch (this) {
    AppRoute.home     => 'home',
    AppRoute.category => 'category',
    AppRoute.detail   => 'meal_detail',
  };
}


class AppRouter {
  AppRouter._();


  static final GoRouter router = GoRouter(
    
    initialLocation: AppRoute.home.path,

    
    debugLogDiagnostics: true,

    
    errorBuilder: (context, state) => _RouteNotFoundPage(state.error),

    
    routes: [
      
      GoRoute(
        path: AppRoute.home.path,
        name: AppRoute.home.name,
        
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const HomeScreen(),
          transitionDuration: AppDurations.pageTransition,
          reverseTransitionDuration: AppDurations.fast,
          transitionsBuilder: _fadeSlideTransition,
        ),
      ),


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


      GoRoute(
        path: AppRoute.detail.path,
        name: AppRoute.detail.name,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const DetailScreen(),
          transitionDuration: AppDurations.medium,   
          reverseTransitionDuration: AppDurations.standard,
          transitionsBuilder: _slideTransition,
        ),
      ),
    ],
  );



  
  static Widget _slideTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0.04, 0), 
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


extension AppNavigator on BuildContext {
  
  void goHome() => go(AppRoute.home.path);


  void pushCategory(Object extra) => push(AppRoute.category.path, extra: extra);


  void pushDetail(Object extra) => push(AppRoute.detail.path, extra: extra);
}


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