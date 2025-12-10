import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:storebounty_sdk/storebounty_sdk.dart';

class ApiClient {
  final String baseUrl;
  // final String apiKey;
  final http.Client _http = http.Client();

  ApiClient({required this.baseUrl});

  Future<dynamic> request({
    required String endpoint,
    required HttpMethod method,
    Map<String, dynamic>? body,
  }) async {
    final url = Uri.parse('$baseUrl$endpoint');

    try {
      late http.Response res;

      switch (method) {
        case HttpMethod.get:
          res = await _http.get(url, headers: await getNormalHeaderWithToken());
          break;

        case HttpMethod.post:
          res = await _http.post(
            url,
            headers: await getNormalHeaderWithToken(),
            body: jsonEncode(body),
          );
          break;

        // add put/delete...
        case HttpMethod.put:
          res = await _http.put(
            url,
            headers: await getNormalHeaderWithToken(),
            body: jsonEncode(body),
          );
        case HttpMethod.delete:
          // TODO: Handle this case.
          throw UnimplementedError();
      }

      if (res.statusCode >= 400) {
        throw StoreBountyError.fromResponse(res);
      }

      return jsonDecode(res.body);
    } on StoreBountyError {
      rethrow;
    } catch (e) {
      throw NetworkException(message: e.toString());
    }
  }

  Map<String, String> get _headers => {
    "Content-Type": "application/json",
    // "Authorization": "Bearer $apiKey",
  };

  Future<Map<String, String>> getNormalHeader() async {
    final config = await StoreBountySDK.instance.readJsonFromRoot();
    
    var header = Map<String, String>();
    header['Content-type'] = "application/json";
    header['clientId'] = "storebounty";
    header['x-access-channel'] = "mobile-app";
    header['x-app-access-token'] = config['X_ACCESS_TOKEN'];
    return header;
  }

  Future<Map<String, String>> getNormalHeaderWithToken() async {
    final config = await StoreBountySDK.instance.readJsonFromRoot();
    final token = await StoreBountySDK.instance.auth.getSavedToken();
    var header = Map<String, String>();
    header['Content-type'] = "application/json";
    header['clientId'] = "storebounty";
    header['Authorization'] = "Bearer ${token}";
    header['x-access-channel'] = "mobile-app";
    header['x-app-access-token'] = config['X_ACCESS_TOKEN'];
    header['x-customer-token'] = await StoreBountySDK.instance.getToken() ?? '';
    return header;
  }
}
