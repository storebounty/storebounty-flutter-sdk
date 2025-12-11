import 'dart:convert';
import 'dart:developer';

import 'package:storebounty_sdk/src/config/models/image/image_asset.dart' as imageAsset;
import 'package:storebounty_sdk/src/config/models/image/image_query_params.dart';
import 'package:storebounty_sdk/src/config/models/image/product_images.dart' as productImages;
import 'package:storebounty_sdk/storebounty_sdk.dart';

class ImageService {
  final HttpClient _client;
  final Logger _logger;

  ImageService({
    required HttpClient client,
    Logger? logger,
  })  : _client = client,
        _logger = logger ?? Logger();

  /// ---------------------------------------
  /// GET ENTITY IMAGES
  /// ---------------------------------------
  Future<imageAsset.ImageContent?> getImages(ImageQueryParams params) async {
    try {
      _logger.info("ImageService → getEntityImages() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      final endpoint = "/marketplace/v1/public/${configData['STORE_ID']}/media/fetch?entity=${params.entityValue}&ids=${params.entitiesId}&size=${params.sizeValue}";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.get,
        endpoint: endpoint,
      );

      _logger.success("ImageService → getEntityImages() success");

      var data = imageAsset.assetModelFromJson(jsonEncode(response));

      return data.data.content;
    } on NetworkException catch (e) {
      _logger.error("ImageService → getEntityImages() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("ImageService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected image fetch error");
    }
  }

  /// ---------------------------------------
  /// GET SINGLE ENTITY IMAGES
  /// ---------------------------------------
  Future<List<productImages.ProductImagesList>?> getProductImages(String entityId, String entity) async {
    try {
      _logger.info("ImageService → getEntityImages() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      final endpoint = "/marketplace/v1/public/${configData['STORE_ID']}/media/fetch/$entityId?entity=$entity&size=medium";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.get,
        endpoint: endpoint,
      );

      _logger.success("ImageService → getEntityImages() success");

      var data = productImages.productImagesFromJson(jsonEncode(response));

      return data.data.content;
    } on NetworkException catch (e) {
      _logger.error("ImageService → getEntityImages() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("ImageService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected image fetch error");
    }
  }
}