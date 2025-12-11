import 'dart:convert';

OrderResponse orderResponseFromJson(String str) =>
    OrderResponse.fromJson(json.decode(str));

String orderResponseToJson(OrderResponse data) =>
    json.encode(data.toJson());

// ================= ROOT RESPONSE =================

class OrderResponse {
  final String? status;
  final int? code;
  final String? timestamp;
  final PaginatedOrders? data;

  OrderResponse({
    this.status,
    this.code,
    this.timestamp,
    this.data,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) => OrderResponse(
        status: json["status"] as String?,
        code: json["code"] as int?,
        timestamp: json["timestamp"] as String?,
        data: json["data"] == null
            ? null
            : PaginatedOrders.fromJson(json["data"] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "code": code,
        "timestamp": timestamp,
        "data": data?.toJson(),
      };
}

// ================= PAGINATION DATA =================

class PaginatedOrders {
  final bool? isFirstPage;
  final int? totalElements;
  final int? totalPages;
  final bool? isLastPage;
  final List<Order>? orders;
  final int? currentPage;
  final int? pageSize;

  PaginatedOrders({
    this.isFirstPage,
    this.totalElements,
    this.totalPages,
    this.isLastPage,
    this.orders,
    this.currentPage,
    this.pageSize,
  });

  factory PaginatedOrders.fromJson(Map<String, dynamic> json) => PaginatedOrders(
        isFirstPage: json["is_first_page"] as bool?,
        totalElements: json["total_elements"] as int?,
        totalPages: json["total_pages"] as int?,
        isLastPage: json["is_last_page"] as bool?,
        orders: (json["content"] as List<dynamic>?)
            ?.map((e) => Order.fromJson(e as Map<String, dynamic>))
            .toList(),
        currentPage: json["current_page"] as int?,
        pageSize: json["page_size"] as int?,
      );

  Map<String, dynamic> toJson() => {
        "is_first_page": isFirstPage,
        "total_elements": totalElements,
        "total_pages": totalPages,
        "is_last_page": isLastPage,
        "content": orders?.map((e) => e.toJson()).toList(),
        "current_page": currentPage,
        "page_size": pageSize,
      };
}

// ================= ORDER =================

class Order {
  final int? id;
  final String? reference;
  final String? orderDesc;
  final int? userId;
  final double? total;
  final double? subtotal;
  final String? status;
  final String? createdAt;
  final String? updatedAt;
  final List<OrderItem>? items;
  final List<dynamic>? manualPayments;
  final Customer? customer;
  final Staff? staff;
  final Reward? reward;

  Order({
    this.id,
    this.reference,
    this.orderDesc,
    this.userId,
    this.total,
    this.subtotal,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.items,
    this.manualPayments,
    this.customer,
    this.staff,
    this.reward,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: json["id"] as int?,
        reference: json["reference"] as String?,
        orderDesc: json["order_desc"] as String?,
        userId: json["userId"] as int?,
        total: (json["total"] as num?)?.toDouble(),
        subtotal: (json["subtotal"] as num?)?.toDouble(),
        status: json["status"] as String?,
        createdAt: json["createdAt"] as String?,
        updatedAt: json["updatedAt"] as String?,
        items: (json["items"] as List<dynamic>?)
            ?.map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
            .toList(),
        manualPayments: json["manual_payments"] as List<dynamic>?,
        customer: json["customer"] == null
            ? null
            : Customer.fromJson(json["customer"] as Map<String, dynamic>),
        staff: json["staff"] == null
            ? null
            : Staff.fromJson(json["staff"] as Map<String, dynamic>),
        reward: json["reward"] == null
            ? null
            : Reward.fromJson(json["reward"] as Map<String, dynamic>),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "reference": reference,
        "order_desc": orderDesc,
        "userId": userId,
        "total": total,
        "subtotal": subtotal,
        "status": status,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "items": items?.map((e) => e.toJson()).toList(),
        "manual_payments": manualPayments,
        "customer": customer?.toJson(),
        "staff": staff?.toJson(),
        "reward": reward?.toJson(),
      };
}

// ================= ORDER ITEM =================

class OrderItem {
  final int? id;
  final String? productName;
  final String? productCode;
  final String? combinationName;
  final double? price;
  final int? qty;
  final double? margin;
  final int? productId;
  final List<ItemVariant>? itemVariants;

  OrderItem({
    this.id,
    this.productName,
    this.productCode,
    this.combinationName,
    this.price,
    this.qty,
    this.margin,
    this.productId,
    this.itemVariants,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
        id: json["id"] as int?,
        productName: json["product_name"] as String?,
        productCode: json["product_code"] as String?,
        combinationName: json["combination_name"] as String?,
        price: (json["price"] as num?)?.toDouble(),
        qty: json["qty"] as int?,
        margin: (json["margin"] as num?)?.toDouble(),
        productId: json["product_id"] as int?,
        itemVariants: (json["item_variants"] as List<dynamic>?)
            ?.map((e) => ItemVariant.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "product_name": productName,
        "product_code": productCode,
        "combination_name": combinationName,
        "price": price,
        "qty": qty,
        "margin": margin,
        "product_id": productId,
        "item_variants": itemVariants?.map((e) => e.toJson()).toList(),
      };
}

// ================= ITEM VARIANT =================

class ItemVariant {
  final String? variantName;
  final String? entryValue;

  ItemVariant({
    this.variantName,
    this.entryValue,
  });

  factory ItemVariant.fromJson(Map<String, dynamic> json) => ItemVariant(
        variantName: json["variant_name"] as String?,
        entryValue: json["entry_value"] as String?,
      );

  Map<String, dynamic> toJson() => {
        "variant_name": variantName,
        "entry_value": entryValue,
      };
}

// ================= CUSTOMER =================

class Customer {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phone;

  Customer({
    this.id,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
  });

  factory Customer.fromJson(Map<String, dynamic> json) => Customer(
        id: json["id"] as int?,
        firstName: json["first_name"] as String?,
        lastName: json["last_name"] as String?,
        email: json["email"] as String?,
        phone: json["phone"] as String?,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "phone": phone,
      };
}

// ================= STAFF =================

class Staff {
  final int? id;
  final int? userId;
  final int? staffId;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phone;

  Staff({
    this.id,
    this.userId,
    this.staffId,
    this.firstName,
    this.lastName,
    this.email,
    this.phone,
  });

  factory Staff.fromJson(Map<String, dynamic> json) => Staff(
        id: json["id"] as int?,
        userId: json["user_id"] as int?,
        staffId: json["staff_id"] as int?,
        firstName: json["first_name"] as String?,
        lastName: json["last_name"] as String?,
        email: json["email"] as String?,
        phone: json["phone"] as String?,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "user_id": userId,
        "staff_id": staffId,
        "first_name": firstName,
        "last_name": lastName,
        "email": email,
        "phone": phone,
      };
}

// ================= REWARD =================

class Reward {
  final dynamic value;
  final dynamic valueCap;
  final String? type;
  final dynamic redemptionId;

  Reward({
    this.value,
    this.valueCap,
    this.type,
    this.redemptionId,
  });

  factory Reward.fromJson(Map<String, dynamic> json) => Reward(
        value: json["value"],
        valueCap: json["value_cap"],
        type: json["type"] as String?,
        redemptionId: json["redemption_id"],
      );

  Map<String, dynamic> toJson() => {
        "value": value,
        "value_cap": valueCap,
        "type": type,
        "redemption_id": redemptionId,
      };
}
