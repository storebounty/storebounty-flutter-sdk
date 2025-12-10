library storebounty_sdk;

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:storebounty_sdk/src/config/core/api_client.dart';
import 'package:storebounty_sdk/src/config/core/constants.dart';
import 'package:storebounty_sdk/src/config/core/http_client.dart';
import 'package:storebounty_sdk/src/services/auction_service.dart';
import 'package:storebounty_sdk/src/services/auth_service.dart';
import 'package:storebounty_sdk/src/services/cart_service.dart';
import 'package:storebounty_sdk/src/services/favorite_service.dart';
import 'package:storebounty_sdk/src/services/image_service.dart';
import 'package:storebounty_sdk/src/services/orders_service.dart';
import 'package:storebounty_sdk/src/services/products_service.dart';
import 'package:storebounty_sdk/src/services/profile_service.dart';
import 'package:storebounty_sdk/src/services/store_service.dart';
import 'package:storebounty_sdk/src/services/utils_service.dart';
import 'package:storebounty_sdk/src/utils/cache.dart';
import 'package:storebounty_sdk/src/utils/logger.dart';
import 'package:storebounty_sdk/src/config/core/storebounty_error.dart';


// Export all public classes from storebounty.dart
export 'src/storebounty.dart';
export 'src/config/core/extentions.dart';

// Add more services as you build them

/// StoreBounty SDK Singleton
class StoreBountySDK {
  static final StoreBountySDK instance = StoreBountySDK._internal();

  late final HttpClient _client;
  late final Logger _logger;

  Cache<String>? _tokenCache;
  Cache<String>? _storeCache;
  String? _configPath;

  // Services
  late final AuthService auth;
  late final ProductsService products;
  late final ProfileService profile;
  late final StoreService store;
  late final ImageService image;
  late final OrdersService orders;
  late final UtilsService utils;
  late final CartService cart;
  late final AuctionService auction;
  late final FavoriteService favorite;

  bool _initialized = false;

  StoreBountySDK._internal();

  readJsonFromRoot() async {
    try {
      if (_configPath == null || _configPath!.isEmpty) {
        throw StoreBountyError(message: 'Config path cannot be empty');
      }

      final jsonString = await rootBundle.loadString(_configPath!);
      
      if (jsonString.isEmpty) {
        _logger.error("config file is empty");
        throw StoreBountyError(message: 'Config file is empty');
      }

      final jsonData = jsonDecode(jsonString) as Map<String, dynamic>;

      if (jsonData['STORE_ID'] == null ||
          jsonData['STORE_ID'] == "" ||
          jsonData['STORE_ID'] == "YOUR STORE_ID") {
        _logger.error("Seems you have not added your store id");
        throw StoreBountyError(message: 'Seems you have not added your store id');
      }

      if (jsonData['X_ACCESS_TOKEN'] == null ||
          jsonData['X_ACCESS_TOKEN'] == "" ||
          jsonData['X_ACCESS_TOKEN'] == "YOUR STORE TOKEN") {
            _logger.error("Seems you have not added your store x-access-token");
        throw StoreBountyError(
            message: 'Seems you have not added your store x-access-token');
      }

      return jsonData;
    } catch (e) {
      if (e is StoreBountyError) rethrow;
      if (e is FlutterError && e.toString().contains('Unable to load asset')) {
        _logger.error("Config file not found at path: $_configPath");
        throw StoreBountyError(message: 'Config file not found at path: $_configPath');
      }
      if (e is FormatException) {
        _logger.error("Invalid JSON format in config file: $_configPath");
        throw StoreBountyError(message: 'Invalid JSON format in config file: $_configPath');
      }
      _logger.error("Failed to read config file: $e");
      throw StoreBountyError(message: 'Failed to read config file: $e');
    }
  }

  /// --------------------------------------------------------------------------
  /// INITIALIZE SDK
  /// --------------------------------------------------------------------------
  Future<void> initialize({
    Cache<String>? tokenCache,
    Cache<String>? storeCache,
    Logger? logger,
    Map<String, String>? defaultHeaders,
    String? configPath,
    bool debug = false,
  }) async {
    if (_initialized) {
      if (debug) _logger.info("StoreBountySDK already initialized");
      return;
    }

    try {
      _configPath = configPath ?? 'config/storebounty.json';
      _logger = logger ?? Logger();
      _logger.setDebugMode(debug);
      _tokenCache = tokenCache;
      _storeCache = storeCache ?? await PersistentCache.getInstance<String>(
        namespace: 'storebounty_store_cache',
        toEncodable: (value) => value,
        fromDecodable: (raw) => raw,
      );

      final apiClient = ApiClient(baseUrl: BASE_URL);
      _client = HttpClient(apiClient);

      auth = AuthService(
        client: _client,
        tokenCache: _tokenCache,
        logger: _logger,
      );

      image = ImageService(
        client: _client,
        logger: _logger,
      );

      products = ProductsService(
        imageService: image,
        client: _client,
        logger: _logger,
      );

      profile = ProfileService(
        client: _client,
        dataCache: _tokenCache,
        logger: _logger,
      );

      store = StoreService(
        client: _client,
        logger: _logger,
        storeCache: _storeCache!,
      );

      orders = OrdersService(
        storeService: store,
        client: _client,
        logger: _logger,
      );

      utils = UtilsService();

      cart = CartService(
        dataCache: _tokenCache,
        client: _client,
        logger: _logger,
        storeService: store
      );

      auction = AuctionService(
        client: _client,
        logger: _logger,
      );

      favorite = FavoriteService(
        dataCache: _tokenCache,
        logger: _logger,
      );



      _initialized = true;
      if (debug) _logger.success("StoreBountySDK initialized successfully");
    } catch (e) {
      if (debug) _logger.error("Failed to initialize StoreBountySDK: $e");
      rethrow;
    }
  }

  /// Check if user is authenticated
  Future<bool> isLoggedIn() async {
    if (_tokenCache == null) return false;
    final token = await _tokenCache!.get("access_token");
    return token != null && token.isNotEmpty;
  }

  /// Get the saved token
  Future<String?> getToken() async {
    if (_tokenCache == null) return null;
    return await _tokenCache!.get("access_token");
  }

  /// Logout: clears token and flushes session
  Future<void> logout() async {
    await auth.logout();
  }

  /// Get cached user data
  Future<String?> getCachedUser() async {
    if (_tokenCache == null) return null;
    return await _tokenCache!.get("user");
  }

  /// Clear all SDK caches / cleanup
  Future<void> reset() async {
    if (_tokenCache != null) {
      await _tokenCache!.clear();
    }
    if (_storeCache != null) {
      await _storeCache!.clear();
    }
    _logger.info("StoreBountySDK reset completed");
  }
}
