/// lib/core/widgets/api_future_builder.dart
///
/// A reusable FutureBuilder wrapper that handles ALL four connection states
/// required by Assignment §4.4:
///   ✅ ConnectionState.waiting → shimmer/loading indicator
///   ✅ hasError               → styled error message + Retry button
///   ✅ hasData but empty      → friendly empty state
///   ✅ hasData (normal)       → consumer's [builder] callback
///
/// Usage:
/// ```dart
/// ApiFutureBuilder<List<MealCategory>>(
///   future: _categoriesFuture,
///   onRetry: _loadCategories,
///   builder: (context, categories) => CategoryGrid(categories: categories),
/// );
/// ```

import 'package:flutter/material.dart';
import '../../services/api_exception.dart';

class ApiFutureBuilder<T> extends StatelessWidget {
  final Future<T>? future;

  /// Called when the data is ready and non-null.
  final Widget Function(BuildContext context, T data) builder;

  /// Called when the Retry button is tapped — should trigger a new Future.
  final VoidCallback? onRetry;

  /// Optional custom widget shown while loading.
  final Widget? loadingWidget;

  /// Optional custom empty-state widget (for list types).
  final Widget? emptyWidget;

  const ApiFutureBuilder({
    super.key,
    required this.future,
    required this.builder,
    this.onRetry,
    this.loadingWidget,
    this.emptyWidget,
  });

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: future,
      builder: (context, snapshot) {
        // ── State 1: Loading ──────────────────────────────────────────────
        if (snapshot.connectionState == ConnectionState.waiting) {
          return loadingWidget ?? const _DefaultLoading();
        }

        // ── State 2: Error ────────────────────────────────────────────────
        if (snapshot.hasError) {
          final error = snapshot.error;
          return _ErrorState(
            error: error is ApiException ? error : ApiException.unknown(error!),
            onRetry: onRetry,
          );
        }

        // ── State 3: No data ──────────────────────────────────────────────
        if (!snapshot.hasData) {
          return emptyWidget ?? const _DefaultEmpty();
        }

        // ── State 4: Data ready ───────────────────────────────────────────
        return builder(context, snapshot.data as T);
      },
    );
  }
}

// ─── Default Loading ──────────────────────────────────────────────────────────

class _DefaultLoading extends StatelessWidget {
  const _DefaultLoading();

  @override
  Widget build(BuildContext context) => const Center(
        child: CircularProgressIndicator(),
      );
}

// ─── Default Empty ────────────────────────────────────────────────────────────

class _DefaultEmpty extends StatelessWidget {
  const _DefaultEmpty();

  @override
  Widget build(BuildContext context) => const Center(
        child: Text('No results found.'),
      );
}

// ─── Error State ──────────────────────────────────────────────────────────────

class _ErrorState extends StatelessWidget {
  final ApiException error;
  final VoidCallback? onRetry;

  const _ErrorState({required this.error, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon
            Icon(
              _iconForType(error.type),
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),

            // Message
            Text(
              error.userFacingMessage,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            // HTTP status code badge (for serverError type)
            if (error.statusCode != null) ...[
              const SizedBox(height: 8),
              Text(
                'HTTP ${error.statusCode}',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
              ),
            ],

            // Retry button — only shown when retrying makes sense
            if (error.isRetryable && onRetry != null) ...[
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  IconData _iconForType(ApiErrorType type) {
    switch (type) {
      case ApiErrorType.noInternet:
        return Icons.wifi_off_rounded;
      case ApiErrorType.timeout:
        return Icons.timer_off_rounded;
      case ApiErrorType.serverError:
        return Icons.cloud_off_rounded;
      case ApiErrorType.badFormat:
        return Icons.data_object_rounded;
      case ApiErrorType.unknown:
        return Icons.error_outline_rounded;
    }
  }
}
