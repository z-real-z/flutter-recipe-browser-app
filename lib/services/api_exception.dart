


enum ApiErrorType {
  noInternet,
  timeout,
  serverError,
  badFormat,
  unknown,
}

class ApiException implements Exception {
  

  final ApiErrorType type;
  final String message;
  final int? statusCode;       
  final Object? originalError; 

  

  const ApiException({
    required this.type,
    required this.message,
    this.statusCode,
    this.originalError,
  });

  

  
  factory ApiException.noInternet({Object? originalError}) => ApiException(
        type: ApiErrorType.noInternet,
        message: 'No internet connection. Please check your network and retry.',
        originalError: originalError,
      );

  
  factory ApiException.timeout({Object? originalError}) => ApiException(
        type: ApiErrorType.timeout,
        message: 'Request timed out. Please try again.',
        originalError: originalError,
      );

  
  factory ApiException.serverError(int statusCode, {Object? originalError}) =>
      ApiException(
        type: ApiErrorType.serverError,
        statusCode: statusCode,
        message: 'Server returned HTTP $statusCode. Please try again later.',
        originalError: originalError,
      );

  
  factory ApiException.badFormat({Object? originalError}) => ApiException(
        type: ApiErrorType.badFormat,
        message: 'Unexpected data format received.',
        originalError: originalError,
      );

  
  factory ApiException.unknown(Object error) => ApiException(
        type: ApiErrorType.unknown,
        message: 'An unexpected error occurred: $error',
        originalError: error,
      );


  
  String get userFacingMessage => message;

  bool get isRetryable => true;

  String get icon => switch (type) {
        ApiErrorType.noInternet => '⌀',
        ApiErrorType.timeout    => '⏱',
        ApiErrorType.serverError => '✕',
        ApiErrorType.badFormat  => '✕',
        ApiErrorType.unknown    => '✕',
      };

  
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