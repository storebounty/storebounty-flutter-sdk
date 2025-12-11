import 'dart:async';

import 'package:http/http.dart' as http;

class NetworkException implements Exception {
  final String message;
  final int? statusCode;
  final String? url;

  NetworkException({
    required this.message,
    this.statusCode,
    this.url,
  });

  @override
  String toString() {
    if (statusCode != null) {
      return "NetworkException (HTTP $statusCode): $message";
    }
    return "NetworkException: $message";
  }

  /// Factory for HTTP response errors (statusCode >= 400)
  factory NetworkException.fromResponse(http.Response response) {
    String message = 'Unknown error occurred';
    try {
      message = response.body.isNotEmpty ? response.body : message;
    } catch (_) {}

    // Customize messages for common status codes
    switch (response.statusCode) {
      case 400:
        message = 'Bad Request: $message';
        break;
      case 401:
        message = 'Unauthorized: $message';
        break;
      case 403:
        message = 'Forbidden: $message';
        break;
      case 404:
        message = 'Not Found: $message';
        break;
      case 500:
        message = 'Internal Server Error: $message';
        break;
    }

    return NetworkException(
      message: message,
      statusCode: response.statusCode,
      url: response.request?.url.toString(),
    );
  }

  /// Factory for general network errors (timeouts, no internet, etc.)
  factory NetworkException.fromError(Object error) {
    String message = 'An unexpected network error occurred';

    if (error is http.ClientException) {
      message = error.message;
    } else if (error is TimeoutException) {
      message = 'Request timed out. Please check your internet connection.';
    }

    return NetworkException(message: message);
  }
}
