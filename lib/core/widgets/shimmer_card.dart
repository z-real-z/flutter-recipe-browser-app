
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../constants/app_colors.dart';
import '../constants/app_spacing.dart';

class LumiereShimmer extends StatelessWidget {
  final Widget child;

  const LumiereShimmer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.surfaceContainer,
      highlightColor: AppColors.surfaceContainerHigh,
      period: const Duration(milliseconds: 1600),
      child: child,
    );
  }
}

// ─── BASE SHIMMER BOX ─────────────────────────────────────────────────────────
/// A basic skeleton rectangle. The shimmer package animates the gradient over it.
class ShimmerBox extends StatelessWidget {
  final double? width;
  final double height;
  final double borderRadius;

  const ShimmerBox({
    super.key,
    this.width,
    required this.height,
    this.borderRadius = AppRadius.sm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
    );
  }
}

// ─── HOME SCREEN — CATEGORY GRID SHIMMER ─────────────────────────────────────
class ShimmerCategoryGrid extends StatelessWidget {
  const ShimmerCategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return LumiereShimmer(
      child: GridView.builder(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.screenH,
          vertical: AppSpacing.md,
        ),
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: AppSpacing.md,
          mainAxisSpacing: AppSpacing.md,
          childAspectRatio: 0.76,
        ),
        itemCount: 6,
        itemBuilder: (_, __) => const _ShimmerCategoryCard(),
      ),
    );
  }
}

class _ShimmerCategoryCard extends StatelessWidget {
  const _ShimmerCategoryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: AppRadius.rLg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image area
          ShimmerBox(height: 140, borderRadius: AppRadius.lg),
          const SizedBox(height: AppSpacing.sm),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerBox(width: 90, height: 16, borderRadius: AppRadius.xs),
                const SizedBox(height: AppSpacing.xs),
                const ShimmerBox(height: 11),
                const SizedBox(height: AppSpacing.xxs),
                ShimmerBox(width: 70, height: 11, borderRadius: AppRadius.xs),
                const SizedBox(height: AppSpacing.sm),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── CATEGORY SCREEN — MEAL LIST SHIMMER ─────────────────────────────────────
class ShimmerMealList extends StatelessWidget {
  const ShimmerMealList({super.key});

  @override
  Widget build(BuildContext context) {
    return LumiereShimmer(
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        itemCount: 8,
        separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.xs),
        itemBuilder: (_, __) => const _ShimmerMealListItem(),
      ),
    );
  }
}

class _ShimmerMealListItem extends StatelessWidget {
  const _ShimmerMealListItem();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.screenH),
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: AppRadius.rCard,
      ),
      child: Row(
        children: [
          ShimmerBox(width: 80, height: 80, borderRadius: AppRadius.md),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ShimmerBox(height: 15),
                const SizedBox(height: AppSpacing.xs),
                ShimmerBox(
                  width: MediaQuery.sizeOf(context).width * 0.28,
                  height: 15,
                ),
                const SizedBox(height: AppSpacing.xs),
                ShimmerBox(
                  width: 60,
                  height: 11,
                  borderRadius: AppRadius.pill,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          const Icon(Icons.chevron_right, color: AppColors.outlineVariant, size: 18),
        ],
      ),
    );
  }
}

// ─── DETAIL SCREEN SHIMMER ────────────────────────────────────────────────────
class ShimmerDetailScreen extends StatelessWidget {
  const ShimmerDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LumiereShimmer(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero image
            ShimmerBox(height: 300, borderRadius: 0),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Meal name
                  const ShimmerBox(height: 34),
                  const SizedBox(height: AppSpacing.xs),
                  ShimmerBox(
                    width: MediaQuery.sizeOf(context).width * 0.55,
                    height: 34,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  // Badge row
                  const Row(children: [
                    ShimmerBox(width: 80, height: 30),
                    SizedBox(width: AppSpacing.xs),
                    ShimmerBox(width: 100, height: 30),
                    SizedBox(width: AppSpacing.xs),
                    ShimmerBox(width: 70, height: 30),
                  ]),
                  const SizedBox(height: AppSpacing.xxl),
                  // Section title
                  const ShimmerBox(width: 140, height: 18, borderRadius: AppRadius.xs),
                  const SizedBox(height: AppSpacing.md),
                  // Ingredient chips
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: List.generate(
                      9,
                      (_) => const ShimmerBox(width: 100, height: 34),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  // Instructions section
                  const ShimmerBox(width: 160, height: 18, borderRadius: AppRadius.xs),
                  const SizedBox(height: AppSpacing.md),
                  ...List.generate(4, (_) => const Column(children: [
                    ShimmerBox(height: 13),
                    SizedBox(height: AppSpacing.xxs),
                    ShimmerBox(height: 13),
                    SizedBox(height: AppSpacing.xs),
                  ])),
                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}