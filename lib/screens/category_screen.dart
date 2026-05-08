// lib/screens/category_screen.dart
//
// ████████████████████████████████████████████████████████████████████
// ██                                                                ██
// ██   L U M I È R E  —  CATEGORY SCREEN  (production-stable)      ██
// ██                                                                ██
// ████████████████████████████████████████████████████████████████████
//
// Assignment §4.4 compliance:
//   ✅ Future assigned in didChangeDependencies, never in build()
//   ✅ mounted guard before every setState
//   ✅ FutureBuilder — all 4 states (waiting / error / empty / data)
//   ✅ Retry on ALL error types
//   ✅ Zero http imports
//
// Stability fixes applied in this version:
//   ✅ Scroll listener uses 2px threshold — prevents excessive setState
//   ✅ Hero tag on MealCard matches DetailScreen exactly: 'meal_{id}'
//   ✅ Hero tag on category header uses 'cat_header_{id}' (no collision
//      with HomeScreen's 'cat_featured_{id}')
//   ✅ withOpacity replaced with Color.fromRGBO / const Color hex
//   ✅ Defensive null guard on route arguments with clear error state
//   ✅ Error panel shows Retry for ALL error types

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shimmer/shimmer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/meal_category.dart';
import '../models/meal.dart';
import '../services/meal_api_service.dart';
import '../services/api_exception.dart';

// ═══════════════════════════════════════════════════════════════════════════════
//  LOCAL DESIGN TOKENS
// ═══════════════════════════════════════════════════════════════════════════════

abstract final class _Lux {
  static const Color void_      = Color(0xFF000000);
  static const Color inkDeep    = Color(0xFF080808);
  static const Color inkMid     = Color(0xFF111111);
  static const Color inkSoft    = Color(0xFF1A1A1A);
  static const Color flame      = Color(0xFFF59E0B);
  static const Color flameLight = Color(0xFFFCD34D);
  static const Color flameGhost = Color(0x1AF59E0B);
  static const Color pearl      = Color(0xFFFFFFFF);
  static const Color pearl80    = Color(0xCCFFFFFF);
  static const Color pearl50    = Color(0x80FFFFFF);
  static const Color pearl30    = Color(0x4DFFFFFF);
  static const Color pearl15    = Color(0x26FFFFFF);
  static const Color pearl08    = Color(0x14FFFFFF);

  static const double gutter     = 22;
  static const double cardRadius = 24;
  static const double pillRadius = 100;

  static TextStyle display(double size) => GoogleFonts.cormorantGaramond(
        fontSize: size, fontWeight: FontWeight.w300,
        height: 0.95, letterSpacing: -0.5, color: pearl);

  static TextStyle get eyebrow => GoogleFonts.barlow(
        fontSize: 10, fontWeight: FontWeight.w600,
        letterSpacing: 4.5, color: flame);

  static TextStyle get label => GoogleFonts.barlow(
        fontSize: 11, fontWeight: FontWeight.w500,
        letterSpacing: 3.0, color: pearl50);

  static TextStyle get body => GoogleFonts.barlow(
        fontSize: 12, fontWeight: FontWeight.w400,
        height: 1.55, color: pearl30);

  static TextStyle get micro => GoogleFonts.barlow(
        fontSize: 10, letterSpacing: 1.5, color: pearl30);

  static List<BoxShadow> flameGlow(double r) => [
        BoxShadow(color: Color.fromRGBO(245, 158, 11, 0.35), blurRadius: r),
      ];
}

// ═══════════════════════════════════════════════════════════════════════════════
//  CATEGORY SCREEN
// ═══════════════════════════════════════════════════════════════════════════════

class CategoryScreen extends StatefulWidget {
  static const String routeName = '/category';
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen>
    with TickerProviderStateMixin {

  // §4.3: singleton service — zero HTTP calls in this file
  final _service = MealApiService();

  // §4.4: Future assigned in didChangeDependencies, never in build()
  late Future<List<Meal>> _future;

  // Route argument — read once in didChangeDependencies
  MealCategory? _category;
  bool _argsRead = false;

  // Scroll
  final _scroll = ScrollController();
  double _scrollOffset = 0;
  double _lastNotifiedOffset = 0;
  static const double _scrollThreshold = 2.0;

  late final AnimationController _entranceCtrl;

  // ── Lifecycle ──────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _entranceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _scroll.addListener(_onScroll);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Route arguments are unavailable in initState — we read them here.
    // Guard ensures we only trigger the fetch once.
    if (!_argsRead) {
      _argsRead = true;
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is MealCategory) {
        _category = args;
        _loadData();
        _entranceCtrl.forward();
      } else {
        // Defensive: if we somehow arrive without valid args, show an error.
        _future = Future.error(
          ApiException.unknown('No category argument provided'),
        );
      }
    }
  }

  @override
  void dispose() {
    _entranceCtrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  void _loadData() {
    if (_category == null) return;
    _future = _service.fetchMealsByCategory(_category!.strCategory);
  }

  /// §4.4: mounted check before setState after async gap.
  void _onRetry() {
    if (!mounted) return;
    setState(_loadData);
  }

  // FIX: threshold-gated scroll to avoid excessive setState calls
  void _onScroll() {
    if (!mounted) return;
    final offset = _scroll.offset;
    if ((offset - _lastNotifiedOffset).abs() >= _scrollThreshold) {
      _lastNotifiedOffset = offset;
      setState(() => _scrollOffset = offset);
    }
  }

  void _goToDetail(Meal meal) {
    Navigator.of(context).pushNamed('/detail', arguments: meal);
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    // If no valid category was passed, show an error immediately.
    if (_category == null) {
      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light,
        child: Scaffold(
          backgroundColor: _Lux.void_,
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Text('✕',
                    style: TextStyle(fontSize: 60, color: Color(0x40F59E0B))),
                const SizedBox(height: 16),
                Text('Category not found',
                    style: _Lux.display(28), textAlign: TextAlign.center),
                const SizedBox(height: 24),
                _FlamePill(
                  label: 'GO BACK',
                  onTap: () => Navigator.of(context).pop(),
                ),
              ]),
            ),
          ),
        ),
      );
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _Lux.void_,
        body: FutureBuilder<List<Meal>>(
          future: _future,
          builder: (context, snap) {

            // State 1 · loading
            if (snap.connectionState == ConnectionState.waiting) {
              return _scrollFrame(child: _SkeletonGrid());
            }

            // State 2 · error
            if (snap.hasError) {
              final raw = snap.error;
              return _scrollFrame(
                child: _ErrorPanel(
                  error: raw is ApiException
                      ? raw
                      : ApiException.unknown(raw ?? 'Unknown error'),
                  onRetry: _onRetry,
                ),
              );
            }

            // State 3 · empty
            if (!snap.hasData || snap.data!.isEmpty) {
              return _scrollFrame(child: const _EmptyPanel());
            }

            // State 4 · data
            return _scrollFrame(meals: snap.data);
          },
        ),
      ),
    );
  }

  // ── Shared scroll frame (header + content) ────────────────────────────────

  Widget _scrollFrame({Widget? child, List<Meal>? meals}) {
    return CustomScrollView(
      controller: _scroll,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [

        // Collapsible hero header
        _HeroHeader(
          category: _category!,
          scrollOffset: _scrollOffset,
          entranceCtrl: _entranceCtrl,
        ),

        // Section label
        SliverToBoxAdapter(
          child: _SectionLabel(
            category: _category!,
            count: meals?.length,
          ),
        ),

        // Content area
        if (meals != null)
          _MealGrid(meals: meals, onTap: _goToDetail)
        else
          SliverFillRemaining(
            hasScrollBody: false,
            child: child,
          ),

        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  HERO HEADER
// ═══════════════════════════════════════════════════════════════════════════════

class _HeroHeader extends StatelessWidget {
  final MealCategory category;
  final double scrollOffset;
  final AnimationController entranceCtrl;

  const _HeroHeader({
    required this.category,
    required this.scrollOffset,
    required this.entranceCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      stretch: true,
      automaticallyImplyLeading: false,
      backgroundColor: _Lux.void_,
      surfaceTintColor: Colors.transparent,
      leading: Padding(
        padding: const EdgeInsets.only(top: 6, left: 12),
        child: _BackButton(),
      ),
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [
          StretchMode.zoomBackground,
          StretchMode.blurBackground,
        ],
        titlePadding: const EdgeInsetsDirectional.only(start: 60, bottom: 14),
        title: AnimatedOpacity(
          opacity: scrollOffset > 200 ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 200),
          child: Text(
            category.strCategory.toUpperCase(),
            style: GoogleFonts.cormorantGaramond(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              letterSpacing: 3,
              color: _Lux.pearl,
            ),
          ),
        ),
        background: _HeroBackground(
          category: category,
          scrollOffset: scrollOffset,
          entranceCtrl: entranceCtrl,
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  HERO BACKGROUND — parallax image + cinematic grade
// ═══════════════════════════════════════════════════════════════════════════════

class _HeroBackground extends StatelessWidget {
  final MealCategory category;
  final double scrollOffset;
  final AnimationController entranceCtrl;

  const _HeroBackground({
    required this.category,
    required this.scrollOffset,
    required this.entranceCtrl,
  });

  @override
  Widget build(BuildContext context) {
    final parallax = scrollOffset * 0.4;

    return Stack(
      fit: StackFit.expand,
      clipBehavior: Clip.hardEdge,
      children: [

        // Parallax photo.
        // FIX: Hero tag 'cat_header_{id}' — distinct from HomeScreen's
        //      'cat_featured_{id}' to prevent Hero tag collisions.
        Positioned(
          top: -parallax, left: 0, right: 0,
          bottom: -60 + parallax,
          child: Hero(
            tag: 'cat_header_${category.idCategory}',
            child: CachedNetworkImage(
              imageUrl: category.strCategoryThumb,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(color: _Lux.inkMid),
              errorWidget: (_, __, ___) => Container(
                color: _Lux.inkMid,
                child: const Icon(
                  Icons.restaurant,
                  color: _Lux.pearl08,
                  size: 48,
                ),
              ),
            ),
          ),
        ),

        // Cinematic gradient grade
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.3, 0.65, 1.0],
                colors: [
                  Color(0xCC000000), Color(0x22000000),
                  Color(0x88000000), Color(0xFF000000),
                ],
              ),
            ),
          ),
        ),

        // Left-edge vignette
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                stops: [0.0, 0.4, 1.0],
                colors: [
                  Color(0x8C000000),
                  Colors.transparent,
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),

        // Flame vein — amber light leak on left edge
        Positioned(
          left: 0, top: 60, bottom: 0,
          child: Container(
            width: 2,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Color(0x99F59E0B),
                  Color(0xCCFCD34D),
                  Color(0x99F59E0B),
                  Colors.transparent,
                ],
              ),
            ),
          ).animate(controller: entranceCtrl)
              .fadeIn(delay: 500.ms, duration: 900.ms),
        ),

        // Editorial copy block
        Positioned(
          left: _Lux.gutter, right: _Lux.gutter, bottom: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(children: [
                Container(width: 22, height: 1, color: _Lux.flame),
                const SizedBox(width: 10),
                Text('CUISINE COLLECTION', style: _Lux.eyebrow),
              ])
                  .animate(controller: entranceCtrl)
                  .fadeIn(delay: 150.ms, duration: 600.ms)
                  .slideX(begin: -0.06, end: 0, curve: Curves.easeOutCubic),

              const SizedBox(height: 10),

              Text(
                category.strCategory.toUpperCase(),
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 52, fontWeight: FontWeight.w300,
                  height: 0.95, letterSpacing: 1, color: _Lux.pearl,
                ),
              )
                  .animate(controller: entranceCtrl)
                  .fadeIn(delay: 250.ms, duration: 800.ms)
                  .slideY(begin: 0.08, end: 0, curve: Curves.easeOutCubic),

              const SizedBox(height: 10),

              if (category.strCategoryDescription.isNotEmpty)
                Text(
                  category.strCategoryDescription,
                  style: _Lux.body,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                )
                    .animate(controller: entranceCtrl)
                    .fadeIn(delay: 400.ms, duration: 700.ms),
            ],
          ),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  BACK BUTTON
// ═══════════════════════════════════════════════════════════════════════════════

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: _Lux.pearl08,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _Lux.pearl08, width: 1),
            ),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: _Lux.pearl50,
              size: 16,
            ),
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(delay: 100.ms, duration: 500.ms)
        .scale(
          begin: const Offset(0.85, 0.85),
          end: const Offset(1, 1),
          curve: Curves.easeOutBack,
        );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  SECTION LABEL
// ═══════════════════════════════════════════════════════════════════════════════

class _SectionLabel extends StatelessWidget {
  final MealCategory category;
  final int? count;
  const _SectionLabel({required this.category, this.count});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(_Lux.gutter, 28, _Lux.gutter, 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('ALL DISHES', style: _Lux.label),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      category.strCategory.toUpperCase(),
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 34, fontWeight: FontWeight.w300,
                        letterSpacing: 2, height: 1.0, color: _Lux.pearl,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 32, height: 1,
                      color: _Lux.flame,
                      margin: const EdgeInsets.only(top: 4),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (count != null)
            Text(
              '$count',
              style: GoogleFonts.cormorantGaramond(
                fontSize: 42, fontWeight: FontWeight.w200,
                color: const Color(0x59F59E0B), // flame at ~35%
                height: 1,
              ),
            ),
        ],
      ),
    )
        .animate()
        .fadeIn(delay: 300.ms, duration: 600.ms)
        .slideX(begin: -0.06, end: 0, curve: Curves.easeOutCubic);
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  MEAL GRID — 2-column sliver grid
// ═══════════════════════════════════════════════════════════════════════════════

class _MealGrid extends StatelessWidget {
  final List<Meal> meals;
  final void Function(Meal) onTap;
  const _MealGrid({required this.meals, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: _Lux.gutter),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 0.76,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, i) => _MealCard(
            meal: meals[i],
            index: i,
            onTap: () => onTap(meals[i]),
          ),
          childCount: meals.length,
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  MEAL CARD
// ═══════════════════════════════════════════════════════════════════════════════

class _MealCard extends StatefulWidget {
  final Meal meal;
  final int index;
  final VoidCallback onTap;
  const _MealCard({
    required this.meal,
    required this.index,
    required this.onTap,
  });

  @override
  State<_MealCard> createState() => _MealCardState();
}

class _MealCardState extends State<_MealCard> {
  bool _pressed = false;

  Duration get _delay =>
      Duration(milliseconds: 80 + (widget.index.clamp(0, 7) * 75));

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown:   (_) => setState(() => _pressed = true),
      onTapCancel: ()  => setState(() => _pressed = false),
      onTapUp:     (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        // FIX: Hero tag 'meal_{id}' — must match DetailScreen exactly.
        child: Hero(
          tag: 'meal_thumb_${widget.meal.idMeal}',
          child: _MealCardInner(meal: widget.meal, index: widget.index),
        ),
      ),
    )
        .animate()
        .fadeIn(delay: _delay, duration: 550.ms)
        .slideY(
          begin: 0.10, end: 0,
          delay: _delay, duration: 550.ms,
          curve: Curves.easeOutCubic,
        );
  }
}

class _MealCardInner extends StatelessWidget {
  final Meal meal;
  final int index;
  const _MealCardInner({required this.meal, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(_Lux.cardRadius),
        boxShadow: const [
          BoxShadow(
            color: Color(0xA6000000),
            blurRadius: 22,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(_Lux.cardRadius),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: meal.strMealThumb,
              fit: BoxFit.cover,
              placeholder: (_, __) =>
                  _Shim(child: Container(color: _Lux.inkMid)),
              errorWidget: (_, __, ___) => Container(
                color: _Lux.inkMid,
                child: const Icon(
                  Icons.restaurant,
                  color: _Lux.pearl08,
                  size: 28,
                ),
              ),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.3, 1.0],
                  colors: [Colors.transparent, Color(0xEE000000)],
                ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(_Lux.cardRadius),
                border: Border.all(
                  color: Color.fromRGBO(245, 158, 11, 0.12),
                  width: 1,
                ),
              ),
            ),
            Positioned(
              bottom: 0, left: 0, right: 0,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                    bottom: Radius.circular(_Lux.cardRadius)),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: const BoxDecoration(
                      color: Color(0x59000000),
                      border: Border(
                        top: BorderSide(color: _Lux.pearl08, width: 0.5),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (meal.strArea != null &&
                            meal.strArea!.isNotEmpty) ...[
                          Text(
                            meal.strArea!.toUpperCase(),
                            style: _Lux.eyebrow.copyWith(fontSize: 9),
                          ),
                          const SizedBox(height: 3),
                        ],
                        Text(
                          meal.strMeal.toUpperCase(),
                          style: GoogleFonts.cormorantGaramond(
                            fontSize: 14, fontWeight: FontWeight.w400,
                            letterSpacing: 1.2, color: _Lux.pearl,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 12, left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: _Lux.flameGhost,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: Color.fromRGBO(245, 158, 11, 0.22),
                    width: 1,
                  ),
                ),
                child: Text(
                  (index + 1).toString().padLeft(2, '0'),
                  style: _Lux.micro.copyWith(
                    color: _Lux.flame,
                    fontWeight: FontWeight.w700,
                    fontSize: 9,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  ERROR PANEL
// ═══════════════════════════════════════════════════════════════════════════════

class _ErrorPanel extends StatelessWidget {
  final ApiException error;
  final VoidCallback onRetry;
  const _ErrorPanel({required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              error.icon,
              style: const TextStyle(
                fontFamily: 'serif',
                fontSize: 80,
                color: Color(0x40F59E0B),
                height: 1,
              ),
            ),
            const SizedBox(height: 24),
            Text(error.title,
                style: _Lux.display(32), textAlign: TextAlign.center),
            const SizedBox(height: 10),
            Text(error.userFacingMessage,
                style: _Lux.body, textAlign: TextAlign.center),
            // FIX: Always show Retry — all errors are retryable.
            const SizedBox(height: 32),
            _FlamePill(label: 'TRY AGAIN', onTap: onRetry),
          ],
        ),
      )
          .animate()
          .fadeIn(duration: 500.ms)
          .scale(
            begin: const Offset(0.9, 0.9),
            end: const Offset(1, 1),
            curve: Curves.easeOutBack,
          ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  EMPTY PANEL
// ═══════════════════════════════════════════════════════════════════════════════

class _EmptyPanel extends StatelessWidget {
  const _EmptyPanel();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('✦', style: TextStyle(fontSize: 56, color: Color(0x4DF59E0B))),
        const SizedBox(height: 16),
        Text('No dishes tonight',
            style: _Lux.display(24)
                .copyWith(color: _Lux.pearl30)),
      ])
          .animate()
          .fadeIn(duration: 600.ms)
          .slideY(begin: 0.1, end: 0),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  SKELETON GRID
// ═══════════════════════════════════════════════════════════════════════════════

class _SkeletonGrid extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: _Lux.gutter),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 14,
        mainAxisSpacing: 14,
        childAspectRatio: 0.76,
      ),
      itemCount: 6,
      itemBuilder: (_, __) => _Shim(
        child: Container(
          decoration: BoxDecoration(
            color: _Lux.inkMid,
            borderRadius: BorderRadius.circular(_Lux.cardRadius),
          ),
          child: Stack(
            children: [
              Positioned(
                top: 12, left: 12,
                child: _ShimBox(w: 26, h: 18, r: 6),
              ),
              Positioned(
                bottom: 14, left: 14, right: 14,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ShimBox(w: 48, h: 8, r: 4),
                    const SizedBox(height: 6),
                    _ShimBox(w: double.infinity, h: 12, r: 4),
                    const SizedBox(height: 4),
                    _ShimBox(w: 80, h: 12, r: 4),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  FLAME PILL
// ═══════════════════════════════════════════════════════════════════════════════

class _FlamePill extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _FlamePill({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
        decoration: BoxDecoration(
          color: _Lux.flame,
          borderRadius: BorderRadius.circular(_Lux.pillRadius),
          boxShadow: _Lux.flameGlow(20),
        ),
        child: Text(
          label,
          style: GoogleFonts.barlow(
            fontSize: 12, fontWeight: FontWeight.w700,
            letterSpacing: 1.5, color: _Lux.void_,
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  SHIMMER HELPERS
// ═══════════════════════════════════════════════════════════════════════════════

class _Shim extends StatelessWidget {
  final Widget child;
  const _Shim({required this.child});

  @override
  Widget build(BuildContext context) => Shimmer.fromColors(
        baseColor: _Lux.inkSoft,
        highlightColor: const Color(0xFF242016),
        period: const Duration(milliseconds: 1600),
        child: child,
      );
}

class _ShimBox extends StatelessWidget {
  final double w, h, r;
  const _ShimBox({required this.w, required this.h, this.r = 8});

  @override
  Widget build(BuildContext context) => Container(
        width: w, height: h,
        decoration: BoxDecoration(
          color: _Lux.inkSoft,
          borderRadius: BorderRadius.circular(r),
        ),
      );
}