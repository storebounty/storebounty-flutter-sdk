import 'dart:convert';
import 'package:storebounty_sdk/storebounty_sdk.dart';

import '../config/core/http_client.dart';
import '../config/core/http_method.dart';
import '../config/models/store/store_models.dart' as storeModel;
import '../utils/cache.dart';
import '../utils/logger.dart';

class StoreService {
  final HttpClient _client;
  final Logger _logger;
  final Cache<String> _storeCache;

  StoreService({
    required HttpClient client,
    required Logger logger,
    required Cache<String> storeCache,
  })  : _client = client,
        _logger = logger,
        _storeCache = storeCache;

  /// Get store from cache or fetch from API
  Future<storeModel.StoreData?> getStore({bool forceRefresh = false}) async {
    const cacheKey = 'store_data';
    
    if (!forceRefresh) {
      final cached = await _storeCache.get(cacheKey);
      if (cached != null) {
        _logger.info('Store retrieved from cache');
        var dashData = storeModel.storeModelFromMap(cached);
        return dashData.data;
      }
    }

    try {
      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      final endpoint = "/marketplace/${configData['VERSION']}/mobile/${configData['STORE_ID']}/load";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.get,
        endpoint: endpoint,
      );

      // final store = Store.fromJson(response.data);
      
      // Cache for 1 hour
      await _storeCache.set(
        cacheKey, 
        jsonEncode(response),
        ttl: const Duration(hours: 1),
      );
      
      _logger.info('Store fetched and cached');
      var dashData = storeModel.storeModelFromMap(jsonEncode(response));
      return dashData.data;
    } catch (e) {
      _logger.error('Failed to fetch store: $e');
      return null;
    }
  }

  /// Get store currency from cache
  Future<String?> getStoreCurrency() async {
    const cacheKey = 'store_data';
    final cached = await _storeCache.get(cacheKey);
    if (cached != null) {
      // final storeData = jsonDecode(cached);
      var dashData = storeModel.storeModelFromMap(cached);
      return dashData.data?.info?.currencyCode ?? "NGN";
    }
    
    // If not cached, fetch store data
    final store = await getStore();
    return store?.info?.currencyCode ?? "NGN";
  }

  /// Clear store cache
  Future<void> clearStoreCache() async {
    await _storeCache.remove('store_data');
    _logger.info('Store cache cleared');
  }
}