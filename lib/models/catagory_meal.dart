import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

import '../models/meal.dart';


class CategoryMealCard extends StatefulWidget {
  final Meal meal;
  final int index;
  final VoidCallback onTap;

  const CategoryMealCard({
    super.key,
    required this.meal,
    required this.index,
    required this.onTap,
  });

  @override
  State<CategoryMealCard> createState() => _CategoryMealCardState();
}

class _CategoryMealCardState extends State<CategoryMealCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressController;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _pressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
      lowerBound: 0.0,
      upperBound: 0.03,
    );
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  // Stagger delay: first 8 cards animate, rest appear instantly
  Duration get _staggerDelay {
    final staggerIndex = widget.index.clamp(0, 7);
    return Duration(milliseconds: 100 + staggerIndex * 80);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pressController,
      builder: (context, child) {
        final scale = 1.0 - _pressController.value;
        return Transform.scale(
          scale: scale,
          child: child,
        );
      },
      child: GestureDetector(
        onTapDown: (_) {
          setState(() => _isPressed = true);
          _pressController.forward();
        },
        onTapUp: (_) {
          setState(() => _isPressed = false);
          _pressController.reverse();
          widget.onTap();
        },
        onTapCancel: () {
          setState(() => _isPressed = false);
          _pressController.reverse();
        },
        child: _buildCard(),
      )
          .animate()
          .fadeIn(
            delay: _staggerDelay,
            duration: const Duration(milliseconds: 600),
          )
          .slideY(
            begin: 0.18,
            end: 0,
            delay: _staggerDelay,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOutCubic,
          ),
    );
  }

  Widget _buildCard() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        // Layered shadow for floating depth
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.6),
            blurRadius: 20,
            offset: const Offset(0, 10),
            spreadRadius: -4,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // ── Hero image ────────────────────────────────────────────────
            Hero(
              tag: 'meal_thumb_${widget.meal.idMeal}',
              child: CachedNetworkImage(
                imageUrl: widget.meal.strMealThumb,
                fit: BoxFit.cover,
                placeholder: (context, url) => _buildImageShimmer(),
                errorWidget: (context, url, error) => Container(
                  color: const Color(0xFF1A1A1A),
                  child: const Icon(
                    Icons.restaurant,
                    color: Color(0xFF333333),
                    size: 32,
                  ),
                ),
              ),
            ),

            // ── Gradient overlay ──────────────────────────────────────────
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.0, 0.45, 1.0],
                  colors: [
                    Colors.transparent,
                    Color(0x44000000),
                    Color(0xEE000000),
                  ],
                ),
              ),
            ),

            // ── Index badge (top left) ─────────────────────────────────────
            Positioned(
              top: 12,
              left: 12,
              child: _buildIndexBadge(),
            ),

            // ── Meal name (bottom) ────────────────────────────────────────
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: _buildMealLabel(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndexBadge() {
    final indexStr = (widget.index + 1).toString().padLeft(2, '0');
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFC9A84C),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        indexStr,
        style: GoogleFonts.cormorantGaramond(
          color: Colors.black,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1,
        ),
      ),
    );
  }

  Widget _buildMealLabel() {
    // Truncate long meal names elegantly
    final name = widget.meal.strMeal;
    final displayName = name.length > 28 ? '${name.substring(0, 26)}...' : name;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Optional: area tag if available
        if (widget.meal.strArea != null && widget.meal.strArea!.isNotEmpty)
          Text(
            widget.meal.strArea!.toUpperCase(),
            style: GoogleFonts.cormorantGaramond(
              color: const Color(0xFFC9A84C),
              fontSize: 9,
              letterSpacing: 2.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        if (widget.meal.strArea != null && widget.meal.strArea!.isNotEmpty)
          const SizedBox(height: 2),
        Text(
          displayName.toUpperCase(),
          style: GoogleFonts.cormorantGaramond(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.8,
            height: 1.25,
          ),
        ),
      ],
    );
  }

  Widget _buildImageShimmer() {
    return Shimmer.fromColors(
      baseColor: const Color(0xFF1C1C1C),
      highlightColor: const Color(0xFF2A2A2A),
      child: Container(color: const Color(0xFF1C1C1C)),
    );
  }
}