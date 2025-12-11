// order_model.dart
// Null-safe Dart model for the `mainDataCreateOrder` structure you provided.

import 'dart:convert';


class CreateOrderRequest {
  CreateOrderRequest({
    this.discountCode,
    required this.payOnDelivery,
    this.items,
    this.customer,
    this.channel,
    this.deliveryAddress,
    this.pickupAddress,
    this.deliveryCharge,
    this.gatewayCharges,
    this.deliveryOption,
    this.deliveryService,
    this.formFields,
    this.paymentOption,
    this.paymentGateway,
  });

  final String? discountCode;
  final bool payOnDelivery;

  /// Items kept as a list of maps (each item is a Map<String, dynamic>)
  final List<Map<String, dynamic>>? items;

  /// Customer stored as a map
  final Map<String, dynamic>? customer;

  final String? channel;

  /// delivery_address must be a Map
  final Map<String, dynamic>? deliveryAddress;

  /// pickup_address must be a Map
  final Map<String, dynamic>? pickupAddress;

  final num? deliveryCharge;
  final dynamic gatewayCharges; // keep dynamic because structure may vary
  final String? deliveryOption;
  final Map<String, dynamic>? deliveryService;
  final Map<String, dynamic>? formFields;
  final String? paymentOption;
  final String? paymentGateway;

  CreateOrderRequest copyWith({
    String? discountCode,
    bool? payOnDelivery,
    List<Map<String, dynamic>>? items,
    Map<String, dynamic>? customer,
    String? channel,
    Map<String, dynamic>? deliveryAddress,
    Map<String, dynamic>? pickupAddress,
    num? deliveryCharge,
    dynamic gatewayCharges,
    String? deliveryOption,
    Map<String, dynamic>? deliveryService,
    Map<String, dynamic>? formFields,
    String? paymentOption,
    String? paymentGateway,
  }) {
    return CreateOrderRequest(
      discountCode: discountCode ?? this.discountCode,
      payOnDelivery: payOnDelivery ?? this.payOnDelivery,
      items: items ?? this.items,
      customer: customer ?? this.customer,
      channel: channel ?? this.channel,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      pickupAddress: pickupAddress ?? this.pickupAddress,
      deliveryCharge: deliveryCharge ?? this.deliveryCharge,
      gatewayCharges: gatewayCharges ?? this.gatewayCharges,
      deliveryOption: deliveryOption ?? this.deliveryOption,
      deliveryService: deliveryService ?? this.deliveryService,
      formFields: formFields ?? this.formFields,
      paymentOption: paymentOption ?? this.paymentOption,
      paymentGateway: paymentGateway ?? this.paymentGateway,
    );
  }

  factory CreateOrderRequest.fromMap(Map<String, dynamic> map) {
    return CreateOrderRequest(
      discountCode: map['discount_code'] as String?,
      payOnDelivery: map['pay_on_delivery'] as bool? ?? false,
      items: map['items'] != null
          ? List<Map<String, dynamic>>.from(
              (map['items'] as List).map((e) => Map<String, dynamic>.from(e as Map)))
          : null,
      customer: map['customer'] != null
          ? Map<String, dynamic>.from(map['customer'] as Map)
          : null,
      channel: map['channel'] as String?,
      deliveryAddress: map['delivery_address'] != null
          ? Map<String, dynamic>.from(map['delivery_address'] as Map)
          : null,
      pickupAddress: map['pickup_address'] != null
          ? Map<String, dynamic>.from(map['pickup_address'] as Map)
          : null,
      deliveryCharge: map['delivery_charge'] != null
          ? (map['delivery_charge'] as num)
          : null,
      gatewayCharges: map['gateway_charges'],
      deliveryOption: map['delivery_option'] as String?,
      deliveryService: map['delivery_service'] != null
          ? Map<String, dynamic>.from(map['delivery_service'] as Map)
          : null,
      formFields: map['form_fields'] != null
          ? Map<String, dynamic>.from(map['form_fields'] as Map)
          : null,
      paymentOption: map['payment_option'] as String?,
      paymentGateway: map['payment_gateway'] as String?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'discount_code': discountCode,
      'pay_on_delivery': payOnDelivery,
      'items': items,
      'customer': customer,
      'channel': channel,
      'delivery_address': deliveryAddress,
      'pickup_address': pickupAddress,
      'delivery_charge': deliveryCharge,
      'gateway_charges': gatewayCharges,
      'delivery_option': deliveryOption,
      'delivery_service': deliveryService,
      'form_fields': formFields,
      'payment_option': paymentOption,
      'payment_gateway': paymentGateway,
    }..removeWhere((key, value) => value == null);
  }

  @override
  String toString() => 'CreateOrderRequest(${toMap()})';
}
