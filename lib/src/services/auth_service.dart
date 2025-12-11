

import 'dart:convert';

import 'package:storebounty_sdk/src/utils/device_info.dart';
import 'package:storebounty_sdk/storebounty_sdk.dart';

class AuthService {
  final HttpClient _client;
  final Cache<String>? _dataCache;
  final Logger _logger;

  AuthService({
    required HttpClient client,
    Cache<String>? tokenCache,
    Logger? logger,
  })  : _client = client,
        _dataCache = tokenCache,
        _logger = logger ?? Logger();

  /// ---------------------------------------
  /// LOGIN
  /// ---------------------------------------
  Future<LoginResponse> login(LoginRequest request) async {
    try {
      _logger.info("AuthService → login() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      var fingerPrint = await getDeviceFingerprint();

      var data = {
        "app_id": "storebounty",
        "business_id": configData['STORE_ID'],
        "username": request.email,
        "password": request.password,
        "platform": "mobile",
        "fingerprint": fingerPrint
      };

      final endpoint = "/accounts/api/v1/auth/customers/token";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.post,
        endpoint: endpoint,
        body: data,
      );

      final loginResponse = LoginResponse.fromJson(response);
    
      // Save token for reuse if needed
      if (loginResponse.token != null && _dataCache != null) {
        await Future.wait([
          _dataCache.set("access_token", loginResponse.token!),
          _dataCache.set("user", jsonEncode(response['data']['customer']))
        ]);
        _logger.info("Token saved successfully");
      } else {
        _logger.warning("Token cache is null - token not saved");
      }

      _logger.success("AuthService → login() success");

      return loginResponse;
    } on NetworkException catch (e) {
      _logger.error("AuthService → login() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("AuthService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected login error");
    }
  }

  /// ---------------------------------------
  /// REGISTER
  /// ---------------------------------------
  Future<LoginResponse> register(RegisterRequest request) async {
    try {
      _logger.info("AuthService → register() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      var fingerPrint = await getDeviceFingerprint();

      var data = {
        "app_id": "storebounty",
        "business_id": configData['STORE_ID'],
        "email": request.email,
        "first_name": request.firstName,
        "last_name": request.lastName,
        "password": request.password,
        "fingerprint": fingerPrint
      };

      _logger.info(jsonEncode(data));

      final endpoint = "/accounts/api/v1/auth/customers/register";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.post,
        endpoint: endpoint,
        body: data,
      );

      final registerResponse = LoginResponse.fromJson(response);

      // Save token for reuse if needed
      if (registerResponse.token != null && _dataCache != null) {
        await _dataCache.set("access_token", registerResponse.token!);
        _logger.info("Token saved successfully after registration");
      } else {
        _logger.warning("Token cache is null - token not saved after registration");
      }

      _logger.success("AuthService → register() success");

      return registerResponse;
    } on NetworkException catch (e) {
      _logger.error("AuthService → register() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("AuthService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected registration error");
    }
  }

  /// ---------------------------------------
  /// FORGOT PASSWORD
  /// ---------------------------------------
  Future<dynamic> forgotPassword(String email) async {
    try {
      _logger.info("AuthService → forgotPassword() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      var data = {
        "app_id": "storebounty",
        "business_id": configData['STORE_ID'],
        "email": email
      };

      final endpoint = "/accounts/api/v1/auth/customers/otp/send";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      var response = await _client.send(
        method: HttpMethod.post,
        endpoint: endpoint,
        body: data,
      );

      // Save email temporarily in cache after successful request
      if (_dataCache != null) {
        await _dataCache.set("forgot_password_email", email);
      }

      _logger.success("AuthService → forgotPassword() success");
      return response;
    } on NetworkException catch (e) {
      _logger.error("AuthService → forgotPassword() failed: ${e.message}");
      rethrow;
    } catch (e) {
      _logger.error("AuthService → Unexpected forgot password error");
      throw NetworkException(message: "Unexpected forgot password error");
    }
  }

  /// ---------------------------------------
  /// RESET PASSWORD
  /// ---------------------------------------
  Future<dynamic> resetPassword(ResetPasswordRequest request) async {
    try {
      _logger.info("AuthService → resetPassword() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();
      var email = await _dataCache!.get("forgot_password_email");

      var data = {
        "app_id": "storebounty",
        "email": email,
        "business_id": configData['STORE_ID'],
        "otp": request.otp,
        "new_password": request.newPassword,
        "repeat_password": request.repeatPassword
      };

      _logger.info(jsonEncode(data));

      final endpoint = "/accounts/api/v1/auth/customers/password/reset";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      var response = await _client.send(
        method: HttpMethod.post,
        endpoint: endpoint,
        body: data,
      );

      final resetResponse = LoginResponse.fromJson(response);

      
      if (resetResponse.token != null && _dataCache != null) {
        await _dataCache!.set("access_token", resetResponse.token!);
        _logger.info("Token saved successfully after registration");
        _logger.success("AuthService → resetPassword() success");
      } else {
        _logger.warning("Token cache is null - token not saved after registration");
      }
      return response;
    } on NetworkException catch (e) {
      _logger.error("AuthService → resetPassword() failed: ${e.message}");
      rethrow;
    } catch (e) {
      _logger.error("AuthService → Unexpected reset password error");
      throw NetworkException(message: "Unexpected reset password error");
    }
  }
  
  /// ---------------------------------------
  /// VERIFY PASSWORD
  /// ---------------------------------------
  Future<dynamic> verifyEmail(String otp) async {
    try {
      _logger.info("AuthService → verifyEmail() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();
      // var email = await _dataCache!.get("forgot_password_email");

      var data = {
        "app_id": "storebounty",
        // "email": email,
        "business_id": configData['STORE_ID'],
        "otp": otp
      };
      

      _logger.info(jsonEncode(data));

      final endpoint = "/accounts/api/v1/customers/email/verify";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      var response = await _client.send(
        method: HttpMethod.post,
        endpoint: endpoint,
        body: data,
      );

      final resetResponse = LoginResponse.fromJson(response);

      
      if (resetResponse.token != null && _dataCache != null) {
        await Future.wait([
          _dataCache.set("access_token", resetResponse.token!),
          _dataCache.remove("forgot_password_email")
        ]);
        _logger.info("Token saved successfully after email verified");
        _logger.success("AuthService → verifyEmail() success");
      } else {
        _logger.warning("Token cache is null - token not saved after email verified");
      }
      return response;
    } on NetworkException catch (e) {
      _logger.error("AuthService → verifyEmail() failed: ${e.message}");
      rethrow;
    } catch (e) {
      _logger.error("AuthService → Unexpected verify email error");
      throw NetworkException(message: "Unexpected verify email error");
    }
  }

  /// ---------------------------------------
  /// LOGOUT
  /// ---------------------------------------
  Future<void> logout() async {
    try {
      _logger.info("AuthService → logout() started");

      // clear cached token
      if (_dataCache != null) {
        await _dataCache.remove("access_token");
      }

      _logger.success("AuthService → logout() success");
    } on NetworkException catch (e) {
      _logger.error("AuthService → logout() failed: ${e.message}");
      rethrow;
    } catch (e) {
      _logger.error("AuthService → Unexpected logout error");
      throw NetworkException(message: "Unexpected logout error");
    }
  }

  /// ---------------------------------------
  /// GET TOKEN FROM CACHE
  /// ---------------------------------------
  Future<String?> getSavedToken() async {
    if (_dataCache == null) return null;
    return _dataCache.get("access_token");
  }

  /// ---------------------------------------
  /// IS LOGGED IN?
  /// ---------------------------------------
  Future<bool> isLoggedIn() async {
    final token = await getSavedToken();
    _logger.info(token ?? "-");
    return token != null && token.isNotEmpty;
  }
}
