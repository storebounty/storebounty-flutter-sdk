import 'dart:convert';

OrderDetailsModel orderDetailsModelFromMap(String str) => OrderDetailsModel.fromMap(json.decode(str));

String orderDetailsModelToMap(OrderDetailsModel data) => json.encode(data.toMap());

class OrderDetailsModel {
  final bool? success;
  final String? message;
  final OrderData? data;

  OrderDetailsModel({
    this.success,
    this.message,
    this.data,
  });

  factory OrderDetailsModel.fromMap(Map<String, dynamic> json) => OrderDetailsModel(
    success: json["success"],
    message: json["message"],
    data: json["data"] == null ? null : OrderData.fromMap(json["data"]),
  );

  Map<String, dynamic> toMap() => {
    "success": success,
    "message": message,
    "data": data?.toMap(),
  };
}

class OrderData {
  final String? id;
  final String? status;
  final double? total;
  final DateTime? createdAt;
  final List<OrderItem>? items;

  OrderData({
    this.id,
    this.status,
    this.total,
    this.createdAt,
    this.items,
  });

  factory OrderData.fromMap(Map<String, dynamic> json) => OrderData(
    id: json["id"],
    status: json["status"],
    total: json["total"]?.toDouble(),
    createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
    items: json["items"] == null ? [] : List<OrderItem>.from(json["items"]!.map((x) => OrderItem.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "status": status,
    "total": total,
    "createdAt": createdAt?.toIso8601String(),
    "items": items == null ? [] : List<dynamic>.from(items!.map((x) => x.toMap())),
  };
}

class OrderItem {
  final String? productId;
  final String? name;
  final int? quantity;
  final double? price;

  OrderItem({
    this.productId,
    this.name,
    this.quantity,
    this.price,
  });

  factory OrderItem.fromMap(Map<String, dynamic> json) => OrderItem(
    productId: json["productId"],
    name: json["name"],
    quantity: json["quantity"],
    price: json["price"]?.toDouble(),
  );

  Map<String, dynamic> toMap() => {
    "productId": productId,
    "name": name,
    "quantity": quantity,
    "price": price,
  };
}