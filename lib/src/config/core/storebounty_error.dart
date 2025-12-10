import 'dart:convert';
import 'package:http/http.dart' as http;

class StoreBountyError implements Exception {
  final String message;
  final int? statusCode;

  StoreBountyError({required this.message, this.statusCode});

  factory StoreBountyError.fromResponse(http.Response res) {

    return StoreBountyError(
      message: jsonDecode(res.body)['data']["message"] ?? "Unknown error",
      statusCode: res.statusCode,
    );
  }

  @override
  String toString() => "StoreBountyError($statusCode): $message";
}
