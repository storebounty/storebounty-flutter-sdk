import 'dart:convert';

import 'package:storebounty_sdk/src/config/models/auction/auction_model.dart' as auctionModel;
import 'package:storebounty_sdk/storebounty_sdk.dart';

class AuctionService {
  final HttpClient _client;
  final Cache<String>? _dataCache;
  final Logger _logger;

  AuctionService({
    required HttpClient client,
    Cache<String>? dataCache,
    Logger? logger,
  })  : _client = client,
        _dataCache = dataCache,
        _logger = logger ?? Logger();

  /// ---------------------------------------
  /// GET ACTIVE AUCTIONS
  /// ---------------------------------------
  Future<List<auctionModel.AuctionData>> getActiveAuctions() async {
    try {
      _logger.info("AuctionService → getActiveAuctions() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();
      final endpoint = "/marketplace/v1/channel/stores/${configData['STORE_ID']}/customers/auctions/active";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.get,
        endpoint: endpoint,
      );

      var auctionsData = auctionModel.auctionModelFromJson(jsonEncode(response));
      _logger.success("AuctionService → getActiveAuctions() success");
      return auctionsData.data;
    } on NetworkException catch (e) {
      _logger.error("AuctionService → getActiveAuctions() failed: $e");
      rethrow;
    } catch (e, s) {
      _logger.error("AuctionService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected active auctions fetch error");
    }
  }

}