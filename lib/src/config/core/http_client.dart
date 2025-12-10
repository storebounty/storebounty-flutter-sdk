import 'package:storebounty_sdk/src/config/core/api_client.dart';
import 'package:storebounty_sdk/src/config/core/http_method.dart';

class HttpClient {
  final ApiClient _apiClient;

  HttpClient(this._apiClient);

  String get baseUrl => _apiClient.baseUrl;

  Future<Map<String, dynamic>> send({
    required HttpMethod method,
    required String endpoint,
    Map<String, dynamic>? body,
  }) async {
    return await _apiClient.request(
      endpoint: endpoint,
      method: method,
      body: body,
    );
  }
}