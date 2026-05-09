

import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/meal.dart';
import '../services/meal_api_service.dart';
import '../services/api_exception.dart';

abstract final class _S {
  static const Color void_      = Color(0xFF000000);
  static const Color inkDeep    = Color(0xFF080808);
  static const Color inkMid     = Color(0xFF111111);
  static const Color inkSoft    = Color(0xFF1A1A1A);
  static const Color flame      = Color(0xFFF59E0B);
  static const Color flameGhost = Color(0x1AF59E0B);
  static const Color pearl      = Color(0xFFFFFFFF);
  static const Color pearl80    = Color(0xCCFFFFFF);
  static const Color pearl50    = Color(0x80FFFFFF);
  static const Color pearl30    = Color(0x4DFFFFFF);
  static const Color pearl15    = Color(0x26FFFFFF);
  static const Color pearl08    = Color(0x14FFFFFF);

  static const double gutter     = 22;
  static const double cardRadius = 20;

  static TextStyle display(double size) => GoogleFonts.cormorantGaramond(
        fontSize: size, fontWeight: FontWeight.w300,
        height: 0.95, letterSpacing: -0.5, color: pearl);

  static TextStyle get eyebrow => GoogleFonts.barlow(
        fontSize: 10, fontWeight: FontWeight.w600,
        letterSpacing: 4.5, color: flame);

  static TextStyle get body => GoogleFonts.barlow(
        fontSize: 13, fontWeight: FontWeight.w400,
        height: 1.55, color: pearl50);

  static TextStyle get micro => GoogleFonts.barlow(
        fontSize: 10, letterSpacing: 1.5, color: pearl30);
}

class SearchScreen extends StatefulWidget {
  static const String routeName = '/search';
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _service = MealApiService();
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  Timer? _debounce;
  Future<List<Meal>>? _searchFuture;
  String _lastQuery = '';

  @override
  void initState() {
    super.initState();
    
    // Removed auto-focus to prevent keyboard initialization crash on some devices
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   _focusNode.requestFocus();
    // });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    // Only rebuild if the "emptiness" changed (for the clear button)
    final wasEmpty = _controller.text.isEmpty;
    if (query.isEmpty != wasEmpty) {
      setState(() {});
    }
    
    _debounce?.cancel();
    if (query.trim().isEmpty) {
      _searchFuture = null;
      _lastQuery = '';
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _executeSearch(query.trim());
    });
  }

  void _executeSearch(String query) {
    if (!mounted) return;
    if (query == _lastQuery) return;
    _lastQuery = query;
    setState(() {
      _searchFuture = _service.searchMeals(query);
    });
  }

  void _goToDetail(Meal meal) {
    Navigator.of(context).pushNamed('/detail', arguments: meal);
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        resizeToAvoidBottomInset: false, // Prevents layout recalculation crashes
        backgroundColor: _S.void_,
        body: Column(
          children: [
            
            Container(
              padding: EdgeInsets.only(
                top: topPadding + 12,
                left: _S.gutter,
                right: _S.gutter,
                bottom: 16,
              ),
              decoration: const BoxDecoration(
                color: Color(0xFF0A0A0A),
                border: Border(
                  bottom: BorderSide(color: _S.pearl08, width: 0.5),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.of(context).pop(),
                        child: Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(
                            color: _S.pearl08,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: _S.pearl08),
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: _S.pearl50, size: 16,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Text('SEARCH', style: _S.eyebrow.copyWith(
                        fontSize: 12, letterSpacing: 5,
                      )),
                    ],
                  ),
                  const SizedBox(height: 16),

                  Container(
                    decoration: BoxDecoration(
                      color: _S.inkSoft,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: _S.pearl08),
                    ),
                    child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      onChanged: _onSearchChanged,
                      onSubmitted: (val) {
                        _debounce?.cancel();
                        _executeSearch(val.trim());
                      },
                      textInputAction: TextInputAction.search,
                      style: GoogleFonts.barlow(
                        fontSize: 15, color: _S.pearl80,
                        fontWeight: FontWeight.w400,
                      ),
                      cursorColor: _S.flame,
                      decoration: InputDecoration(
                        hintText: 'Search recipes...',
                        hintStyle: GoogleFonts.barlow(
                          fontSize: 15, color: _S.pearl30,
                        ),
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: _S.flame, size: 20,
                        ),
                        suffixIcon: _controller.text.isNotEmpty
                            ? GestureDetector(
                                onTap: () {
                                  _controller.clear();
                                  _onSearchChanged('');
                                },
                                child: const Icon(
                                  Icons.close_rounded,
                                  color: _S.pearl30, size: 18,
                                ),
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: _searchFuture == null
                  ? _InitialHint()
                  : FutureBuilder<List<Meal>>(
                      future: _searchFuture,
                      builder: (context, snap) {
                        
                        if (snap.connectionState == ConnectionState.waiting) {
                          return _LoadingIndicator();
                        }

                        if (snap.hasError) {
                          return _ErrorView(
                            error: snap.error,
                            onRetry: () {
                              if (!mounted) return;
                              setState(() {
                                _searchFuture = _service.searchMeals(_lastQuery);
                              });
                            },
                          );
                        }

                        if (!snap.hasData || snap.data!.isEmpty) {
                          return _EmptyView(query: _lastQuery);
                        }

                        return _ResultsList(
                          meals: snap.data!,
                          onTap: _goToDetail,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultsList extends StatelessWidget {
  final List<Meal> meals;
  final void Function(Meal) onTap;
  const _ResultsList({required this.meals, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(_S.gutter, 16, _S.gutter, 100),
      itemCount: meals.length,
      itemBuilder: (context, i) {
        final meal = meals[i];
        return _SearchResultCard(
          meal: meal,
          index: i,
          onTap: () => onTap(meal),
        );
      },
    );
  }
}

class _SearchResultCard extends StatelessWidget {
  final Meal meal;
  final int index;
  final VoidCallback onTap;
  const _SearchResultCard({
    required this.meal,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: _S.inkMid,
          borderRadius: BorderRadius.circular(_S.cardRadius),
          border: Border.all(color: _S.pearl08),
        ),
        child: Row(
          children: [
            
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(_S.cardRadius),
              ),
              child: SizedBox(
                width: 100, height: 100,
                child: CachedNetworkImage(
                  imageUrl: meal.strMealThumb,
                  memCacheWidth: 300,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(color: _S.inkSoft),
                  errorWidget: (_, __, ___) => Container(
                    color: _S.inkSoft,
                    child: const Icon(Icons.restaurant,
                        color: _S.pearl08, size: 24),
                  ),
                ),
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (meal.strArea != null && meal.strArea!.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          meal.strArea!.toUpperCase(),
                          style: _S.eyebrow.copyWith(fontSize: 9),
                        ),
                      ),
                    Text(
                      meal.strMeal,
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 16, fontWeight: FontWeight.w500,
                        color: _S.pearl80,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (meal.strCategory != null) ...[
                      const SizedBox(height: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: _S.flameGhost,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          meal.strCategory!.toUpperCase(),
                          style: _S.eyebrow.copyWith(fontSize: 8),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                color: _S.pearl15, size: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InitialHint extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.search_rounded,
            size: 56, color: const Color(0x26F59E0B)),
        const SizedBox(height: 16),
        Text('Find your next dish',
            style: _S.display(24).copyWith(color: _S.pearl30)),
        const SizedBox(height: 8),
        Text('Search by meal name',
            style: _S.micro),
      ]),
    )
        .animate()
        .fadeIn(duration: 600.ms)
        .scale(
          begin: const Offset(0.95, 0.95),
          end: const Offset(1, 1),
        );
  }
}

class _LoadingIndicator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: SizedBox(
        width: 32, height: 32,
        child: CircularProgressIndicator(
          color: _S.flame,
          strokeWidth: 2,
        ),
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  final String query;
  const _EmptyView({required this.query});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Text('✦',
            style: TextStyle(fontSize: 48, color: const Color(0x40F59E0B))),
        const SizedBox(height: 16),
        Text('No results',
            style: _S.display(24).copyWith(color: _S.pearl30)),
        const SizedBox(height: 8),
        Text('No meals found for "$query"',
            style: _S.micro, textAlign: TextAlign.center),
      ]),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final Object? error;
  final VoidCallback onRetry;
  const _ErrorView({required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('✕',
            style: TextStyle(fontSize: 48, color: Color(0x40F59E0B))),
        const SizedBox(height: 16),
        Text('Search failed',
            style: _S.display(24).copyWith(color: _S.pearl30)),
        const SizedBox(height: 20),
        GestureDetector(
          onTap: onRetry,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            decoration: BoxDecoration(
              color: _S.flame,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Text(
              'TRY AGAIN',
              style: GoogleFonts.barlow(
                fontSize: 10, fontWeight: FontWeight.w700,
                letterSpacing: 2, color: _S.void_,
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
