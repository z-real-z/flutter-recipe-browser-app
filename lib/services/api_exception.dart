/// lib/services/api_exception.dart
///
/// Custom exception class — required by Assignment §4.1.
/// Thrown by [_checkResponse] for non-200 HTTP responses and by the
/// service layer for networking failures.
///
/// Supports all five error types listed in Assignment §4.5:
///   • [ApiException.noInternet]    ← SocketException
///   • [ApiException.timeout]       ← TimeoutException
///   • [ApiException.serverError]   ← non-200 HTTP status
///   • [ApiException.badFormat]     ← FormatException
///   • [ApiException.unknown]       ← generic catch-all

enum ApiErrorType {
  noInternet,
  timeout,
  serverError,
  badFormat,
  unknown,
}

class ApiException implements Exception {
  // ─── Fields ───────────────────────────────────────────────────────────────

  final ApiErrorType type;
  final String message;
  final int? statusCode;       // populated for serverError type only
  final Object? originalError; // the raw error, useful during debugging

  // ─── Constructor ──────────────────────────────────────────────────────────

  const ApiException({
    required this.type,
    required this.message,
    this.statusCode,
    this.originalError,
  });

  // ─── Named constructors (one per assignment error type) ───────────────────

  /// No internet connection — maps to SocketException.
  factory ApiException.noInternet({Object? originalError}) => ApiException(
        type: ApiErrorType.noInternet,
        message: 'No internet connection. Please check your network and retry.',
        originalError: originalError,
      );

  /// Request took too long — maps to TimeoutException.
  factory ApiException.timeout({Object? originalError}) => ApiException(
        type: ApiErrorType.timeout,
        message: 'Request timed out. Please try again.',
        originalError: originalError,
      );

  /// Server returned a non-200 status code.
  factory ApiException.serverError(int statusCode, {Object? originalError}) =>
      ApiException(
        type: ApiErrorType.serverError,
        statusCode: statusCode,
        message: 'Server returned HTTP $statusCode. Please try again later.',
        originalError: originalError,
      );

  /// Malformed / unexpected JSON structure.
  factory ApiException.badFormat({Object? originalError}) => ApiException(
        type: ApiErrorType.badFormat,
        message: 'Unexpected data format received.',
        originalError: originalError,
      );

  /// Generic catch-all.
  factory ApiException.unknown(Object error) => ApiException(
        type: ApiErrorType.unknown,
        message: 'An unexpected error occurred: $error',
        originalError: error,
      );

  // ─── Helpers ──────────────────────────────────────────────────────────────

  /// Human-readable label for the UI error widget.
  String get userFacingMessage => message;

  /// True when showing a Retry button makes sense.
  ///
  /// All error types are retryable — transient server errors and format
  /// errors may resolve on retry, and unknown errors always deserve a
  /// second chance rather than a dead end.
  bool get isRetryable => true;

  /// Icon character shown in the error UI.
  String get icon => switch (type) {
        ApiErrorType.noInternet => '⌀',
        ApiErrorType.timeout    => '⏱',
        ApiErrorType.serverError => '✕',
        ApiErrorType.badFormat  => '✕',
        ApiErrorType.unknown    => '✕',
      };

  /// Short title shown above the message.
  String get title => switch (type) {
        ApiErrorType.noInternet  => 'No Connection',
        ApiErrorType.timeout     => 'Request Timed Out',
        ApiErrorType.serverError => 'Server Error',
        ApiErrorType.badFormat   => 'Unexpected Data',
        ApiErrorType.unknown     => 'Something Went Wrong',
      };

  @override
  String toString() => 'ApiException(type: $type, status: $statusCode, '
      'message: "$message")';
}