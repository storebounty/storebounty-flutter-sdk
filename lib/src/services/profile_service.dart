import 'dart:convert';

import 'package:storebounty_sdk/src/config/models/profile/address_model.dart' as addressModel;
import 'package:storebounty_sdk/src/config/models/profile/user_model.dart' as userModel;
import 'package:storebounty_sdk/storebounty_sdk.dart';

class ProfileService {
  final HttpClient _client;
  final Cache<String>? _dataCache;
  final Logger _logger;

  ProfileService({
    required HttpClient client,
    Cache<String>? dataCache,
    Logger? logger,
  })  : _client = client,
        _dataCache = dataCache,
        _logger = logger ?? Logger();

  /// ---------------------------------------
  /// GET USER PROFILE
  /// ---------------------------------------
  Future<userModel.UserModel?> getProfile() async {
    try {
      _logger.info("ProfileService → getProfile() started");

      if (_dataCache != null) {
        final cachedUserJson = await _dataCache.get("user");
        if (cachedUserJson != null) {
          final profile = userModel.userModelFromJson(cachedUserJson);
          _logger.success("ProfileService → getProfile() success (from cache)");
          return profile;
        }
      }

      _logger.info("ProfileService → No cached user found");
      return null;
    } catch (e, s) {
      _logger.error("ProfileService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected profile fetch error");
    }
  }

  /// ---------------------------------------
  /// UPDATE USER PROFILE
  /// ---------------------------------------
  Future<userModel.UserModel?> updateProfile({required UserUpdateRequest profileData}) async {
    try {
      _logger.info("ProfileService → updateProfile() started"); 

      var configData = await StoreBountySDK.instance.readJsonFromRoot();
      var storedUserData =  await getProfile();

      final data = {
        "business_id": configData['STORE_ID'],
        "app_id": "storebounty",
        "email": profileData.email ?? storedUserData!.email,
        "first_name": profileData.firstName ?? storedUserData!.firstName,
        "last_name": profileData.lastName ?? storedUserData!.lastName,
        "phone": profileData.phone ?? storedUserData!.phone,
      };

      final endpoint = "/accounts/api/v1/customers/update";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.put,
        endpoint: endpoint,
        body: data,
      );

      // final updatedProfile = UserModel.fromJson(response);
      _logger.info("API Response: ${response['data']['customer']}");
      if(_dataCache != null){
        await _dataCache.set("user", jsonEncode(response['data']['customer']));
      }
      _logger.success("ProfileService → updateProfile() success");

      return null;
    } on NetworkException catch (e) {
      _logger.error("ProfileService → updateProfile() failed: ${e}");
      rethrow;
    } catch (e, s) {
      _logger.error("ProfileService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected profile update error");
    }
  }

  /// ---------------------------------------
  /// GET USER ADDRESSES
  /// ---------------------------------------
  Future<List<addressModel.Address>> getAddresses() async {
    try {
      _logger.info("ProfileService → getAddresses() started");

      final endpoint = "/accounts/api/v1/customers/addresses";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.get,
        endpoint: endpoint,
      );

      var addresses = addressModel.addressModelFromJson(jsonEncode(response));
      _logger.success("ProfileService → getAddresses() success");
      return addresses.data.addresses;
    } on NetworkException catch (e) {
      _logger.error("ProfileService → getAddresses() failed: $e");
      rethrow;
    } catch (e, s) {
      _logger.error("ProfileService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected addresses fetch error");
    }
  }

  /// ---------------------------------------
  /// CREATE NEW ADDRESS
  /// ---------------------------------------
  Future<void> createAddress({
    required String firstName,
    required String lastName,
    required String phone,
    required String email,
    required String address,
    required String city,
    required String countryCode,
    required String regionCode,
    bool isDefault = true,
  }) async {
    try {
      _logger.info("ProfileService → createAddress() started");

      final data = {
        "id": null,
        "first_name": firstName,
        "last_name": lastName,
        "phone": phone,
        "email": email,
        "address": address,
        "city": city,
        "local_area_code": city,
        "post_code": "",
        "landmark": "",
        "country_code": countryCode,
        "region_code": regionCode,
        "is_default": isDefault,
        "google_place_id": "",
        "google_map_search_payload": ""
      };

      final endpoint = "/accounts/api/v1/customers/addresses/add";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      await _client.send(
        method: HttpMethod.post,
        endpoint: endpoint,
        body: data,
      );

      _logger.success("ProfileService → createAddress() success");
    } on NetworkException catch (e) {
      _logger.error("ProfileService → createAddress() failed: $e");
      rethrow;
    } catch (e, s) {
      _logger.error("ProfileService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected address creation error");
    }
  }

}