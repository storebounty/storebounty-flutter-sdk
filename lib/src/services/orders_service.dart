import 'dart:convert';

import 'package:storebounty_sdk/src/config/models/orders/order_details.dart' as orderDetailsModel;
import 'package:storebounty_sdk/src/config/models/orders/order_models.dart' as orderModel;
import 'package:storebounty_sdk/src/config/models/orders/order_payment_init.dart' as initOrderPayment;
import 'package:storebounty_sdk/src/config/models/orders/order_queries.dart';
import 'package:storebounty_sdk/src/config/models/orders/order_request.dart';
import 'package:storebounty_sdk/src/config/models/orders/order_response.dart' as orderResponse;
import 'package:storebounty_sdk/src/services/store_service.dart';
import 'package:storebounty_sdk/storebounty_sdk.dart';


class OrdersService {
  final StoreService _storeService;
  final HttpClient _client;
  final Logger _logger;

  OrdersService({
    required StoreService storeService,
    required HttpClient client,
    Logger? logger,
  })  : _storeService = storeService,
   _client = client,
        _logger = logger ?? Logger();

  /// ---------------------------------------
  /// GET ORDERS (PAGINATED)
  /// ---------------------------------------
  Future<orderModel.PaginatedOrders?> getOrders({
    OrdersQueryParams? params,
  }) async {
    try {
      _logger.info("OrdersService → getOrders() started");

      final pagination = params ?? const OrdersQueryParams();
      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      final queryParams = pagination.toQueryParams();
      final queryString = queryParams.entries
          .map((e) => '${e.key}=${e.value}')
          .join('&');

      final endpoint = "/marketplace/${configData['VERSION']}/mobile/${configData['STORE_ID']}/purchases?$queryString";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.get,
        endpoint: endpoint,
      );

      final ordersResponse = orderModel.orderResponseFromJson(jsonEncode(response));
      _logger.success("OrdersService → getOrders() success");

      return ordersResponse.data;
    } on NetworkException catch (e) {
      _logger.error("OrdersService → getOrders() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("OrdersService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected orders fetch error");
    }
  }

  /// ---------------------------------------
  /// GET ORDER BY ID
  /// ---------------------------------------
  Future<orderDetailsModel.OrderData?> getOrderById(String orderId) async {
    try {
      _logger.info("OrdersService → getOrderById() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      final endpoint = "/marketplace/${configData['VERSION']}/mobile/${configData['STORE_ID']}/orders/$orderId?business_id=${configData['STORE_ID']}";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.get,
        endpoint: endpoint,
      );

      final order = orderDetailsModel.orderDetailsModelFromMap(jsonEncode(response));
      _logger.success("OrdersService → getOrderById() success");

      return order.data;
    } on NetworkException catch (e) {
      _logger.error("OrdersService → getOrderById() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("OrdersService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected order fetch error");
    }
  }

  /// ---------------------------------------
  /// CREATE ORDER
  /// ---------------------------------------
  Future<orderResponse.ResponseData?> createOrder(CreateOrderRequest request) async {
    try {
      _logger.info("OrdersService → createOrder() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      final endpoint = "/marketplace/${configData['VERSION']}/mobile/${configData['STORE_ID']}/orders/create";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.post,
        endpoint: endpoint,
        body: request.toMap(),
      );

      final order = orderResponse.orderCreatedModelFromMap(jsonEncode(response));
      _logger.success("OrdersService → createOrder() success");
      return order.data;
    } on NetworkException catch (e) {
      _logger.error("OrdersService → createOrder() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("OrdersService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected order creation error");
    }
  }

  /// ---------------------------------------
  /// INITIALIZE PAYMENT
  /// ---------------------------------------
  Future<initOrderPayment.InitData?> initializePayment({
    required String orderId,
    required String gateway,
    bool generateLink = true,
  }) async {
    try {
      _logger.info("OrdersService → initializePayment() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      final endpoint = "/marketplace/v1/mobile/${configData['STORE_ID']}/payments/initialize";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final body = {
        "order_id": orderId,
        "gateway": gateway,
        "generate_link": generateLink,
      };

      final response = await _client.send(
        method: HttpMethod.post,
        endpoint: endpoint,
        body: body,
      );

      _logger.success("OrdersService → initializePayment() success");
      var responseData = initOrderPayment.paymentModelFromMap(jsonEncode(response));
      return responseData.data;
    } on NetworkException catch (e) {
      _logger.error("OrdersService → initializePayment() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("OrdersService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected payment initialization error");
    }
  }

  /// ---------------------------------------
  /// GET LOGISTICS
  /// ---------------------------------------
  Future<List<ShippingService>?> getLogistics() async {
    try {
      _logger.info("OrdersService → getLogistics() started");

      var store = await _storeService.getStore(forceRefresh: true);

      _logger.success("OrdersService → getLogistics() success");
      return store?.info?.shippingServices;
    } on NetworkException catch (e) {
      _logger.error("OrdersService → getLogistics() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("OrdersService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected logistics fetch error");
    }
  }

  /// ---------------------------------------
  /// GET PICKUPLOCATION
  /// ---------------------------------------
  Future<List<PickupLocation>?> getPickUpLocation() async {
    try {
      _logger.info("OrdersService → getLogistics() started");

      var store = await _storeService.getStore(forceRefresh: true);

      _logger.success("OrdersService → getLogistics() success");
      return store?.info?.pickupLocations;
    } on NetworkException catch (e) {
      _logger.error("OrdersService → getLogistics() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("OrdersService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected logistics fetch error");
    }
  }

  /// ---------------------------------------
  /// VERIFY TRANSACTION STATUS
  /// ---------------------------------------
  Future<Map<String, dynamic>?> verifyTransactionStatus(String reference) async {
    try {
      _logger.info("OrdersService → verifyTransactionStatus() started");

      var configData = await StoreBountySDK.instance.readJsonFromRoot();

      final endpoint = "/marketplace/v1/mobile/${configData['STORE_ID']}/payments/status";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final body = {
        "reference": reference,
      };

      final response = await _client.send(
        method: HttpMethod.post,
        endpoint: endpoint,
        body: body,
      );

      _logger.success("OrdersService → verifyTransactionStatus() success");
      return response;
    } on NetworkException catch (e) {
      _logger.error("OrdersService → verifyTransactionStatus() failed: ${e.message}");
      rethrow;
    } catch (e, s) {
      _logger.error("OrdersService → Unexpected error: $e\n$s");
      throw NetworkException(message: "Unexpected transaction status verification error");
    }
  }
}