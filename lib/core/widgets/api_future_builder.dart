


import 'package:flutter/material.dart';
import '../../services/api_exception.dart';

class ApiFutureBuilder<T> extends StatelessWidget {
  final Future<T>? future;

  
  final Widget Function(BuildContext context, T data) builder;

  
  final VoidCallback? onRetry;

  
  final Widget? loadingWidget;

  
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
        
        if (snapshot.connectionState == ConnectionState.waiting) {
          return loadingWidget ?? const _DefaultLoading();
        }

        
        if (snapshot.hasError) {
          final error = snapshot.error;
          return _ErrorState(
            error: error is ApiException ? error : ApiException.unknown(error!),
            onRetry: onRetry,
          );
        }

        
        if (!snapshot.hasData) {
          return emptyWidget ?? const _DefaultEmpty();
        }

        
        return builder(context, snapshot.data as T);
      },
    );
  }
}



class _DefaultLoading extends StatelessWidget {
  const _DefaultLoading();

  @override
  Widget build(BuildContext context) => const Center(
        child: CircularProgressIndicator(),
      );
}



class _DefaultEmpty extends StatelessWidget {
  const _DefaultEmpty();

  @override
  Widget build(BuildContext context) => const Center(
        child: Text('No results found.'),
      );
}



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
            
            Icon(
              _iconForType(error.type),
              size: 48,
              color: Theme.of(context).colorScheme.error,
            ),
            const SizedBox(height: 16),

            
            Text(
              error.userFacingMessage,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),

            
            if (error.statusCode != null) ...[
              const SizedBox(height: 8),
              Text(
                'HTTP ${error.statusCode}',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: Theme.of(context).colorScheme.error,
                    ),
              ),
            ],

            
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
