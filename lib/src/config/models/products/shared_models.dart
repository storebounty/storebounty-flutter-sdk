class Pricing {
  final num? currentPrice;
  final num? salesPrice;
  final bool? onSales;
  final num? supplierPrice;
  final num? markup;

  Pricing({
    this.currentPrice,
    this.salesPrice,
    this.onSales,
    this.supplierPrice,
    this.markup,
  });

  factory Pricing.fromJson(Map<String, dynamic> json) => Pricing(
        currentPrice: json['current_price'],
        salesPrice: json['sales_price'],
        onSales: json['on_sales'],
        supplierPrice: json['supplier_price'],
        markup: json['markup'],
      );

  factory Pricing.fromMap(Map<String, dynamic> json) => Pricing.fromJson(json);

  Map<String, dynamic> toJson() => {
        'current_price': currentPrice,
        'sales_price': salesPrice,
        'on_sales': onSales,
        'supplier_price': supplierPrice,
        'markup': markup,
      };

  Map<String, dynamic> toMap() => toJson();
}

class Inventory {
  final String? sku;
  final String? barcode;
  final dynamic quantity;
  final dynamic trackQuantity;
  final dynamic reorderPoint;

  Inventory({
    this.sku,
    this.barcode,
    this.quantity,
    this.trackQuantity,
    this.reorderPoint,
  });

  factory Inventory.fromJson(Map<String, dynamic> json) => Inventory(
        sku: json['sku'],
        barcode: json['barcode'],
        quantity: json['quantity'],
        trackQuantity: json['track_quantity'],
        reorderPoint: json['reorder_point'],
      );

  factory Inventory.fromMap(Map<String, dynamic> json) => Inventory.fromJson(json);

  Map<String, dynamic> toJson() => {
        'sku': sku,
        'barcode': barcode,
        'quantity': quantity,
        'track_quantity': trackQuantity,
        'reorder_point': reorderPoint,
      };

  Map<String, dynamic> toMap() => toJson();
}

class ProductImage {
  final String? baseUrl;
  final String? mediaKey;
  final String? thumbnail;
  final String? medium;

  ProductImage({
    this.baseUrl,
    this.mediaKey,
    this.thumbnail,
    this.medium,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) => ProductImage(
        baseUrl: json['base_url'],
        mediaKey: json['media_key'],
        thumbnail: json['thumbnail'],
        medium: json['medium'],
      );

  factory ProductImage.fromMap(Map<String, dynamic> json) => ProductImage.fromJson(json);

  Map<String, dynamic> toJson() => {
        'base_url': baseUrl,
        'media_key': mediaKey,
        'thumbnail': thumbnail,
        'medium': medium,
      };

  Map<String, dynamic> toMap() => toJson();
}

class Variant {
  final int? id;
  final String? name;
  final dynamic code;
  final String? slug;
  final bool? active;
  final bool? isDefault;
  final List<String> options;

  Variant({
    this.id,
    this.name,
    this.code,
    this.slug,
    this.active,
    this.isDefault,
    this.options = const [],
  });

  factory Variant.fromJson(Map<String, dynamic> json) => Variant(
        id: json['id'],
        name: json['name'],
        code: json['code'],
        slug: json['slug'],
        active: json['active'],
        isDefault: json['is_default'],
        options: List<String>.from(json['options'] ?? []),
      );

  factory Variant.fromMap(Map<String, dynamic> json) => Variant.fromJson(json);

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'code': code,
        'slug': slug,
        'active': active,
        'is_default': isDefault,
        'options': options,
      };

  Map<String, dynamic> toMap() => toJson();
}

class VariantCombination {
  final int? id;
  final String? name;
  final dynamic code;
  final num? currentPrice;
  final num? salesPrice;
  final bool? onSales;
  final num? supplierPrice;
  final num? markup;
  final String? sku;
  final String? barcode;
  final dynamic quantity;
  final dynamic trackQuantity;
  final dynamic reorderPoint;
  final bool? active;
  final bool? isSubscription;
  final dynamic maxBillingCount;
  final dynamic billingCycle;
  final bool? isDefault;

  VariantCombination({
    this.id,
    this.name,
    this.code,
    this.currentPrice,
    this.salesPrice,
    this.onSales,
    this.supplierPrice,
    this.markup,
    this.sku,
    this.barcode,
    this.quantity,
    this.trackQuantity,
    this.reorderPoint,
    this.active,
    this.isSubscription,
    this.maxBillingCount,
    this.billingCycle,
    this.isDefault,
  });

  factory VariantCombination.fromJson(Map<String, dynamic> json) =>
      VariantCombination(
        id: json['id'],
        name: json['name'],
        code: json['code'],
        currentPrice: json['current_price'],
        salesPrice: json['sales_price'],
        onSales: json['on_sales'],
        supplierPrice: json['supplier_price'],
        markup: json['markup'],
        sku: json['sku'],
        barcode: json['barcode'],
        quantity: json['quantity'],
        trackQuantity: json['track_quantity'],
        reorderPoint: json['reorder_point'],
        active: json['active'],
        isSubscription: json['is_subscription'],
        maxBillingCount: json['max_billing_count'],
        billingCycle: json['billing_cycle'],
        isDefault: json['is_default'],
      );

  factory VariantCombination.fromMap(Map<String, dynamic> json) =>
      VariantCombination.fromJson(json);

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'code': code,
        'current_price': currentPrice,
        'sales_price': salesPrice,
        'on_sales': onSales,
        'supplier_price': supplierPrice,
        'markup': markup,
        'sku': sku,
        'barcode': barcode,
        'quantity': quantity,
        'track_quantity': trackQuantity,
        'reorder_point': reorderPoint,
        'active': active,
        'is_subscription': isSubscription,
        'max_billing_count': maxBillingCount,
        'billing_cycle': billingCycle,
        'is_default': isDefault,
      };

  Map<String, dynamic> toMap() => toJson();
}