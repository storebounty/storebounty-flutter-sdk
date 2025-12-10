import 'dart:convert';

import 'package:storebounty_sdk/src/config/models/products/product_details.dart' as productDetailsModel;
import 'package:storebounty_sdk/src/config/models/products/product_models.dart' as productModel;
import 'package:storebounty_sdk/src/config/models/image/image_asset.dart' as imageAsset;
import 'package:storebounty_sdk/storebounty_sdk.dart';

class ProductsService {
  final ImageService _imageService;
  final HttpClient _client;
  final Logger _logger;

  ProductsService({
    required ImageService imageService,
    required HttpClient client,
    Logger? logger,
  })  : 
        _imageService = imageService,
        _client = client,
        _logger = logger ?? Logger();

  /// ---------------------------------------
  /// LOAD DASHBOARD PRODUCTS
  /// ---------------------------------------
  Future<dynamic> loadDashboardProducts() async {
    try {
      _logger.info("ProductsService → loadDashboardProducts() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      final endpoint = "/marketplace/${configData['VERSION']}/mobile/${configData['STORE_ID']}/load";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.get,
        endpoint: endpoint,
      );

      // final productsResponse = ProductsResponse.fromJson(response);
      _logger.success("ProductsService → loadDashboardProducts() success");

      return response;
    } on NetworkException catch (e) {
      _logger.error("ProductsService → loadDashboardProducts() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("ProductsService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected products fetch error");
    }
  }

  /// ---------------------------------------

  /// ---------------------------------------
  /// GET PRODUCTS (PAGINATED)
  /// ---------------------------------------
  Future<productModel.PaginatedProducts?> getProducts({
    ProductsQueryParams? params,
  }) async {
    try {
      _logger.info("ProductsService → getProducts() started");

      final pagination = params ?? const ProductsQueryParams();
      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      final queryParams = pagination.toQueryParams();
      final queryString = queryParams.entries
          .map((e) => '${e.key}=${e.value}')
          .join('&');

      final endpoint = "/marketplace/${configData['VERSION']}/mobile/${configData['STORE_ID']}/products?$queryString";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.get,
        endpoint: endpoint,
      );

      final productsResponse = productModel.productModelFromJson(jsonEncode(response));
      _logger.success("ProductsService → getProducts() success");

      return productsResponse.data;
    } on NetworkException catch (e) {
      _logger.error("ProductsService → getProducts() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("ProductsService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected products fetch error");
    }
  }

  /// ---------------------------------------
  /// GET PRODUCT BY ID
  /// ---------------------------------------
  Future<productDetailsModel.Details?> getProductById(String productId) async {
    try {
      _logger.info("ProductsService → getProductById() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      final endpoint = "/marketplace/${configData['VERSION']}/mobile/${configData['STORE_ID']}/products/$productId?business_id=${configData['STORE_ID']}";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.get,
        endpoint: endpoint,
      );

      final product = productDetailsModel.productDetailsModelFromMap(jsonEncode(response));
      _logger.success("ProductsService → getProductById() success");

      return product.data;
    } on NetworkException catch (e) {
      _logger.error("ProductsService → getProductById() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("ProductsService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected product fetch error");
    }
  }


}