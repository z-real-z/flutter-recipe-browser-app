

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal.dart';
import '../models/ingredient.dart';
import '../services/meal_api_service.dart';
import '../services/api_exception.dart';

// ─── Design tokens (mirrored from home_screen.dart) ──────────────────────────
abstract final class _D {
  static const Color void_    = Color(0xFF000000);
  static const Color inkDeep  = Color(0xFF080808);
  static const Color inkMid   = Color(0xFF111111);
  static const Color inkSoft  = Color(0xFF1A1A1A);

  static const Color flame      = Color(0xFFF59E0B);
  static const Color flameLight = Color(0xFFFCD34D);
  static const Color flameGhost = Color(0x1AF59E0B);

  static const Color pearl    = Color(0xFFFFFFFF);
  static const Color pearl80  = Color(0xCCFFFFFF);
  static const Color pearl50  = Color(0x80FFFFFF);
  static const Color pearl30  = Color(0x4DFFFFFF);
  static const Color pearl15  = Color(0x26FFFFFF);
  static const Color pearl08  = Color(0x14FFFFFF);

  static const double gutter     = 22.0;
  static const double cardRadius = 20.0;

  static TextStyle display(double size) => GoogleFonts.cormorantGaramond(
        fontSize: size,
        fontWeight: FontWeight.w300,
        height: 0.95,
        letterSpacing: -0.5,
        color: pearl,
      );

  static TextStyle displayItalic(double size) => GoogleFonts.cormorantGaramond(
        fontSize: size,
        fontStyle: FontStyle.italic,
        fontWeight: FontWeight.w300,
        color: pearl,
      );

  static TextStyle get eyebrow => GoogleFonts.barlow(
        fontSize: 10,
        fontWeight: FontWeight.w600,
        letterSpacing: 4.5,
        color: flame,
      );

  static TextStyle get body => GoogleFonts.barlow(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.65,
        color: pearl50,
      );

  static TextStyle get micro => GoogleFonts.barlow(
        fontSize: 10,
        letterSpacing: 1.5,
        color: pearl30,
      );

  static List<BoxShadow> flameGlow(double r) => [
        BoxShadow(color: flame.withOpacity(0.4), blurRadius: r),
      ];
}

// ═══════════════════════════════════════════════════════════════════════════════
//  DETAIL SCREEN
// ═══════════════════════════════════════════════════════════════════════════════

class DetailScreen extends StatefulWidget {
  static const String routeName = '/detail';
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen>
    with SingleTickerProviderStateMixin {

  final _service = MealApiService();

  // §4.4 — Future stored here, never created inside build()
  late Future<Meal> _future;

  // The summary Meal passed from CategoryScreen (has id + thumb, no ingredients)
  late Meal _summary;
  bool _argsRead = false;

  // Scroll-linked parallax
  final _scroll = ScrollController();
  double _scrollOffset = 0;

  // Tab: 0 = Ingredients, 1 = Instructions
  int _tab = 0;

  late final AnimationController _entranceCtrl;

  // ── Lifecycle ──────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _entranceCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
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
    // Route args are unavailable in initState — read once here.
    if (!_argsRead) {
      _argsRead = true;
      _summary = ModalRoute.of(context)!.settings.arguments as Meal;
      _loadData();
      _entranceCtrl.forward();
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
    _future = _service.fetchMealById(_summary.idMeal);
  }

  /// §4.4 — mounted check before setState after async gap.
  void _onRetry() {
    if (!mounted) return;
    setState(_loadData);
  }

  void _onScroll() {
    if (!mounted) return;
    setState(() => _scrollOffset = _scroll.offset);
  }

  Future<void> _launchYoutube(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  // ── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _D.void_,
        body: FutureBuilder<Meal>(
          future: _future,
          builder: (context, snap) {

            // ── State 1 · loading ─────────────────────────────────────────
            if (snap.connectionState == ConnectionState.waiting) {
              return _buildScrollFrame(loading: true);
            }

            // ── State 2 · error ───────────────────────────────────────────
            if (snap.hasError) {
              final raw = snap.error;
              final err = raw is ApiException
                  ? raw
                  : ApiException.unknown(raw!);
              return _buildScrollFrame(error: err);
            }

            // ── State 3 · no data ─────────────────────────────────────────
            if (!snap.hasData) {
              return _buildScrollFrame(empty: true);
            }

            // ── State 4 · data ────────────────────────────────────────────
            return _buildScrollFrame(meal: snap.data);
          },
        ),
      ),
    );
  }

  // ─── Scroll frame (collapsible hero + content) ────────────────────────────

  Widget _buildScrollFrame({
    Meal? meal,
    bool loading = false,
    ApiException? error,
    bool empty = false,
  }) {
    return CustomScrollView(
      controller: _scroll,
      physics: const BouncingScrollPhysics(
        parent: AlwaysScrollableScrollPhysics(),
      ),
      slivers: [
        // ── Collapsible hero image ─────────────────────────────────────────
        _HeroSliver(
          meal: meal ?? _summary,
          scrollOffset: _scrollOffset,
          entranceCtrl: _entranceCtrl,
          onBack: () => Navigator.of(context).pop(),
        ),

        // ── Body content ──────────────────────────────────────────────────
        if (loading)
          SliverFillRemaining(
            hasScrollBody: false,
            child: _SkeletonBody(),
          )
        else if (error != null)
          SliverFillRemaining(
            hasScrollBody: false,
            child: _ErrorPanel(error: error, onRetry: _onRetry),
          )
        else if (empty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: _EmptyPanel(),
          )
        else
          _DetailBody(
            meal: meal!,
            tab: _tab,
            onTabChanged: (t) {
              if (mounted) setState(() => _tab = t);
            },
            onLaunchYoutube: _launchYoutube,
          ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  HERO SLIVER — parallax image header
// ═══════════════════════════════════════════════════════════════════════════════

class _HeroSliver extends StatelessWidget {
  final Meal meal;
  final double scrollOffset;
  final AnimationController entranceCtrl;
  final VoidCallback onBack;

  const _HeroSliver({
    required this.meal,
    required this.scrollOffset,
    required this.entranceCtrl,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final screenH = MediaQuery.sizeOf(context).height;
    const expandedH = 0.55;

    return SliverAppBar(
      expandedHeight: screenH * expandedH,
      collapsedHeight: kToolbarHeight + 16,
      pinned: true,
      stretch: true,
      backgroundColor: _D.void_,
      leading: const SizedBox.shrink(),
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            // ── Parallax hero image ──────────────────────────────────────
            Hero(
              tag: 'meal_thumb_${meal.idMeal}',
              child: Transform.translate(
                offset: Offset(0, -scrollOffset * 0.35),
                child: CachedNetworkImage(
                  imageUrl: meal.strMealThumb,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => _Shim(
                    child: Container(color: _D.inkMid),
                  ),
                  errorWidget: (_, __, ___) => Container(
                    color: _D.inkSoft,
                    child: const Icon(Icons.restaurant,
                        color: Color(0xFF333333), size: 48),
                  ),
                ),
              ),
            ),

            // ── Bottom gradient ──────────────────────────────────────────
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.0, 0.55, 1.0],
                  colors: [
                    Color(0x00000000),
                    Color(0x55000000),
                    Color(0xFF000000),
                  ],
                ),
              ),
            ),

            // ── Back button ───────────────────────────────────────────────
            Positioned(
              top: MediaQuery.paddingOf(context).top + 12,
              left: 16,
              child: GestureDetector(
                onTap: onBack,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: _D.pearl08,
                        shape: BoxShape.circle,
                        border: Border.all(color: _D.pearl15),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ),
              )
                  .animate(controller: entranceCtrl)
                  .fadeIn(delay: 200.ms, duration: 400.ms)
                  .slideX(begin: -0.2, end: 0),
            ),

            // ── Meal name & tags overlay ──────────────────────────────────
            Positioned(
              left: _D.gutter,
              right: _D.gutter,
              bottom: 28,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (meal.strArea != null && meal.strArea!.isNotEmpty)
                    Text(
                      meal.strArea!.toUpperCase(),
                      style: _D.eyebrow,
                    ),
                  const SizedBox(height: 6),
                  Text(
                    meal.strMeal,
                    style: _D.display(36),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (meal.strCategory != null &&
                      meal.strCategory!.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    _TagPill(label: meal.strCategory!),
                  ],
                ],
              )
                  .animate(controller: entranceCtrl)
                  .fadeIn(delay: 300.ms, duration: 600.ms)
                  .slideY(begin: 0.15, end: 0, curve: Curves.easeOutCubic),
            ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  DETAIL BODY — tabs + content
// ═══════════════════════════════════════════════════════════════════════════════

class _DetailBody extends StatelessWidget {
  final Meal meal;
  final int tab;
  final ValueChanged<int> onTabChanged;
  final Future<void> Function(String) onLaunchYoutube;

  const _DetailBody({
    required this.meal,
    required this.tab,
    required this.onTabChanged,
    required this.onLaunchYoutube,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: _D.gutter),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 28),

            // ── YouTube banner ────────────────────────────────────────────
            if (meal.strYoutube != null && meal.strYoutube!.isNotEmpty)
              _YoutubeBanner(
                url: meal.strYoutube!,
                onTap: () => onLaunchYoutube(meal.strYoutube!),
              ),

            const SizedBox(height: 32),

            // ── Tab selector ──────────────────────────────────────────────
            _TabBar(current: tab, onChanged: onTabChanged),

            const SizedBox(height: 28),

            // ── Tab content ───────────────────────────────────────────────
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              switchInCurve: Curves.easeOutCubic,
              transitionBuilder: (child, anim) => FadeTransition(
                opacity: anim,
                child: SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(0, 0.06),
                    end: Offset.zero,
                  ).animate(anim),
                  child: child,
                ),
              ),
              child: tab == 0
                  ? _IngredientsTab(
                      key: const ValueKey('ingredients'),
                      ingredients: meal.ingredients,
                    )
                  : _InstructionsTab(
                      key: const ValueKey('instructions'),
                      steps: meal.instructionSteps,
                    ),
            ),

            const SizedBox(height: 60),

            // ── Tags ──────────────────────────────────────────────────────
            if (meal.strTags != null && meal.strTags!.isNotEmpty)
              _TagsRow(tags: meal.strTags!),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}

// ─── YouTube banner ───────────────────────────────────────────────────────────

class _YoutubeBanner extends StatelessWidget {
  final String url;
  final VoidCallback onTap;
  const _YoutubeBanner({required this.url, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: _D.inkMid,
          borderRadius: BorderRadius.circular(_D.cardRadius),
          border: Border.all(color: const Color(0xFFFF0000).withOpacity(0.25)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFF0000).withOpacity(0.08),
              blurRadius: 20,
              spreadRadius: 0,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF0000),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'WATCH ON YOUTUBE',
                      style: _D.eyebrow.copyWith(
                        color: const Color(0xFFFF0000),
                        letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Full recipe video tutorial',
                      style: _D.body.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.open_in_new_rounded,
                color: _D.pearl30,
                size: 18,
              ),
            ],
          ),
        ),
      )
          .animate()
          .fadeIn(delay: 200.ms, duration: 500.ms)
          .slideY(begin: 0.1, end: 0),
    );
  }
}

// ─── Tab bar ──────────────────────────────────────────────────────────────────

class _TabBar extends StatelessWidget {
  final int current;
  final ValueChanged<int> onChanged;
  const _TabBar({required this.current, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _TabChip(
          label: 'INGREDIENTS',
          selected: current == 0,
          onTap: () => onChanged(0),
        ),
        const SizedBox(width: 12),
        _TabChip(
          label: 'INSTRUCTIONS',
          selected: current == 1,
          onTap: () => onChanged(1),
        ),
      ],
    );
  }
}

class _TabChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _TabChip(
      {required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? _D.flame : _D.inkMid,
          borderRadius: BorderRadius.circular(50),
          boxShadow: selected ? _D.flameGlow(16) : null,
        ),
        child: Text(
          label,
          style: GoogleFonts.barlow(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.5,
            color: selected ? _D.void_ : _D.pearl50,
          ),
        ),
      ),
    );
  }
}

// ─── Ingredients tab ──────────────────────────────────────────────────────────

class _IngredientsTab extends StatelessWidget {
  final List<Ingredient> ingredients;
  const _IngredientsTab({super.key, required this.ingredients});

  @override
  Widget build(BuildContext context) {
    if (ingredients.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: Text('No ingredients available',
              style: _D.body),
        ),
      );
    }

    return Column(
      children: ingredients.asMap().entries.map((entry) {
        final i = entry.key;
        final ing = entry.value;
        return _IngredientRow(ingredient: ing, index: i);
      }).toList(),
    );
  }
}

class _IngredientRow extends StatelessWidget {
  final Ingredient ingredient;
  final int index;
  const _IngredientRow({required this.ingredient, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: _D.inkMid,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _D.pearl08),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            // Index dot
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: _D.flameGhost,
                shape: BoxShape.circle,
                border: Border.all(
                  color: _D.flame.withOpacity(0.25),
                ),
              ),
              child: Center(
                child: Text(
                  '${index + 1}',
                  style: GoogleFonts.barlow(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: _D.flame,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),

            // Ingredient name
            Expanded(
              child: Text(
                ingredient.name,
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: _D.pearl80,
                ),
              ),
            ),

            // Measure
            Text(
              ingredient.measure,
              style: GoogleFonts.barlow(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.8,
                color: _D.flame,
              ),
            ),
          ],
        ),
      ),
    )
        .animate()
        .fadeIn(
          delay: Duration(milliseconds: 50 * (index.clamp(0, 10))),
          duration: 400.ms,
        )
        .slideX(begin: -0.05, end: 0);
  }
}

// ─── Instructions tab ─────────────────────────────────────────────────────────

class _InstructionsTab extends StatelessWidget {
  final List<String> steps;
  const _InstructionsTab({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    if (steps.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: Text('No instructions available', style: _D.body),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: steps.asMap().entries.map((entry) {
        final i    = entry.key;
        final step = entry.value;
        return _StepBlock(step: step, index: i);
      }).toList(),
    );
  }
}

class _StepBlock extends StatelessWidget {
  final String step;
  final int index;
  const _StepBlock({required this.step, required this.index});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Step number column
          Column(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: index == 0 ? _D.flame : _D.inkMid,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: index == 0
                        ? _D.flame
                        : _D.pearl15,
                  ),
                ),
                child: Center(
                  child: Text(
                    '${index + 1}',
                    style: GoogleFonts.barlow(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: index == 0 ? _D.void_ : _D.pearl50,
                    ),
                  ),
                ),
              ),
              if (index < 99)
                Container(
                  width: 1,
                  height: 20,
                  color: _D.pearl15,
                  margin: const EdgeInsets.symmetric(vertical: 4),
                ),
            ],
          ),
          const SizedBox(width: 14),

          // Step text
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(step, style: _D.body),
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(
          delay: Duration(milliseconds: 60 * (index.clamp(0, 8))),
          duration: 500.ms,
        )
        .slideY(begin: 0.08, end: 0);
  }
}

// ─── Tags row ─────────────────────────────────────────────────────────────────

class _TagsRow extends StatelessWidget {
  final String tags;
  const _TagsRow({required this.tags});

  @override
  Widget build(BuildContext context) {
    final tagList = tags
        .split(',')
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toList();

    if (tagList.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('TAGS', style: _D.eyebrow),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: tagList.map((t) => _TagPill(label: t)).toList(),
        ),
      ],
    );
  }
}

class _TagPill extends StatelessWidget {
  final String label;
  const _TagPill({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: _D.flameGhost,
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: _D.flame.withOpacity(0.25)),
      ),
      child: Text(
        label.toUpperCase(),
        style: GoogleFonts.barlow(
          fontSize: 9,
          fontWeight: FontWeight.w600,
          letterSpacing: 2,
          color: _D.flame,
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
//  ERROR / EMPTY / SKELETON
// ═══════════════════════════════════════════════════════════════════════════════

class _ErrorPanel extends StatelessWidget {
  final ApiException error;
  final VoidCallback onRetry;
  const _ErrorPanel({required this.error, required this.onRetry});

  String get _title => switch (error.type) {
        ApiErrorType.noInternet => 'No Connection',
        ApiErrorType.timeout    => 'Request Timed Out',
        ApiErrorType.badFormat  => 'Unexpected Data',
        _                       => 'Server Error',
      };

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              error.type == ApiErrorType.noInternet ? '⌀' : '✕',
              style: TextStyle(
                fontFamily: 'serif',
                fontSize: 80,
                color: _D.flame.withOpacity(0.25),
                height: 1,
              ),
            ),
            const SizedBox(height: 24),
            Text(_title, style: _D.display(32), textAlign: TextAlign.center),
            const SizedBox(height: 10),
            Text(error.userFacingMessage,
                style: _D.body, textAlign: TextAlign.center),
            if (error.isRetryable) ...[
              const SizedBox(height: 32),
              _RetryButton(onTap: onRetry),
            ],
          ],
        ),
      )
          .animate()
          .fadeIn(duration: 500.ms)
          .scale(
            begin: const Offset(0.9, 0.9),
            end: const Offset(1.0, 1.0),
            curve: Curves.easeOutBack,
          ),
    );
  }
}

class _EmptyPanel extends StatelessWidget {
  const _EmptyPanel();

  @override
  Widget build(BuildContext context) => Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('✦',
              style: TextStyle(
                  fontSize: 56, color: _D.flame.withOpacity(0.3))),
          const SizedBox(height: 16),
          Text('Recipe not found',
              style: _D.display(24).copyWith(color: _D.pearl30)),
        ])
            .animate()
            .fadeIn(duration: 600.ms)
            .slideY(begin: 0.1, end: 0),
      );
}

class _SkeletonBody extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: _D.gutter),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 28),
          _Shim(child: _ShimBox(w: double.infinity, h: 64, r: _D.cardRadius)),
          const SizedBox(height: 32),
          Row(children: [
            _Shim(child: _ShimBox(w: 130, h: 36, r: 50)),
            const SizedBox(width: 12),
            _Shim(child: _ShimBox(w: 130, h: 36, r: 50)),
          ]),
          const SizedBox(height: 28),
          ...List.generate(
            6,
            (i) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _Shim(
                child: _ShimBox(w: double.infinity, h: 56, r: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RetryButton extends StatelessWidget {
  final VoidCallback onTap;
  const _RetryButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 13),
        decoration: BoxDecoration(
          color: _D.flame,
          borderRadius: BorderRadius.circular(50),
          boxShadow: _D.flameGlow(20),
        ),
        child: Text(
          'TRY AGAIN',
          style: GoogleFonts.barlow(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
            color: _D.void_,
          ),
        ),
      ),
    );
  }
}

// ─── Shimmer helpers ──────────────────────────────────────────────────────────

class _Shim extends StatelessWidget {
  final Widget child;
  const _Shim({required this.child});

  @override
  Widget build(BuildContext context) => Shimmer.fromColors(
        baseColor: _D.inkSoft,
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
        width: w,
        height: h,
        decoration: BoxDecoration(
          color: _D.inkSoft,
          borderRadius: BorderRadius.circular(r),
        ),
      );
}