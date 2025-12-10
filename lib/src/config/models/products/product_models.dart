// lib/src/models/product/product_model.dart
import 'dart:convert';
import 'shared_models.dart';

/// Top-level helpers
ProductModel productModelFromJson(String str) =>
    ProductModel.fromJson(json.decode(str));

String productModelToJson(ProductModel data) => json.encode(data.toJson());

/// Root response model (was RelatedModel)
class ProductModel {
  final String? status;
  final int? code;
  final String? message;
  final String? timestamp;
  final PaginatedProducts? data;

  ProductModel({
    this.status,
    this.code,
    this.message,
    this.timestamp,
    this.data,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    status: json['status'],
    code: json['code'],
    message: json['message'],
    timestamp: json['timestamp'],
    data: json['data'] != null ? PaginatedProducts.fromJson(json['data']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    'code': code,
    'message': message,
    'timestamp': timestamp,
    'data': data?.toJson(),
  };
}

/// Pagination / envelope data
class PaginatedProducts {
  final bool? isFirstPage;
  final int? totalElements;
  final ProductExtras? extras;
  final int? totalPages;
  final bool? isLastPage;
  final List<Product> products;
  final int? currentPage;
  final int? pageSize;

  PaginatedProducts({
    this.isFirstPage,
    this.totalElements,
    this.extras,
    this.totalPages,
    this.isLastPage,
    this.products = const [],
    this.currentPage,
    this.pageSize,
  });

  factory PaginatedProducts.fromJson(Map<String, dynamic> json) => PaginatedProducts(
    isFirstPage: json['is_first_page'],
    totalElements: json['total_elements'],
    extras: json['extras'] != null ? ProductExtras.fromJson(json['extras']) : null,
    totalPages: json['total_pages'],
    isLastPage: json['is_last_page'],
    products:
        (json['content'] as List? ?? [])
            .map((e) => Product.fromJson(e as Map<String, dynamic>))
            .toList(),
    currentPage: json['current_page'],
    pageSize: json['page_size'],
  );

  Map<String, dynamic> toJson() => {
    'is_first_page': isFirstPage,
    'total_elements': totalElements,
    'extras': extras?.toJson(),
    'total_pages': totalPages,
    'is_last_page': isLastPage,
    'content': products.map((e) => e.toJson()).toList(),
    'current_page': currentPage,
    'page_size': pageSize,
  };
}

/// Product (previously Content) — keeps the most useful fields and groups them
class Product {
  final Pricing? pricing;
  final Inventory? inventory;

  final int? id;
  final String? title;
  final String? slug;
  final String? code;
  final String? description;

  final String? createdAt;
  final String? updatedAt;

  final bool? exemptVat;
  final bool? hasVariants;
  final bool? isDefault;

  final int? shippingDurationMin;
  final int? shippingDurationMax;
  final String? shippingDurationMetric;

  final List<ProductImage> images;
  final List<Variant> variants;
  final List<VariantCombination> variantCombinations;

  final String? mediumImageUrl;
  String? thumbnailImageUrl;

  Product({
    this.pricing,
    this.inventory,
    this.id,
    this.title,
    this.slug,
    this.code,
    this.description,
    this.createdAt,
    this.updatedAt,
    this.exemptVat,
    this.hasVariants,
    this.isDefault,
    this.shippingDurationMin,
    this.shippingDurationMax,
    this.shippingDurationMetric,
    this.images = const [],
    this.variants = const [],
    this.variantCombinations = const [],
    this.mediumImageUrl,
    this.thumbnailImageUrl,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    pricing: json['pricing'] != null ? Pricing.fromJson(json['pricing']) : null,
    inventory:
        json['inventory'] != null
            ? Inventory.fromJson(json['inventory'])
            : null,
    id: json['id'],
    title: json['title'],
    slug: json['slug'],
    code: json['code'],
    description: json['description'],
    createdAt: json['created_at'],
    updatedAt: json['updated_at'],
    exemptVat: json['exempt_vat'],
    hasVariants: json['has_variants'],
    isDefault: json['is_default'],
    shippingDurationMin: json['shipping_duration_min'],
    shippingDurationMax: json['shipping_duration_max'],
    shippingDurationMetric: json['shipping_duration_metric'],
    images:
        (json['images'] as List? ?? [])
            .map((e) => ProductImage.fromJson(e as Map<String, dynamic>))
            .toList(),
    variants:
        (json['variants'] as List? ?? [])
            .map((e) => Variant.fromJson(e as Map<String, dynamic>))
            .toList(),
    variantCombinations:
        (json['variant_combinations'] as List? ?? [])
            .map((e) => VariantCombination.fromJson(e as Map<String, dynamic>))
            .toList(),
    mediumImageUrl: json['medium_image_url'],
    thumbnailImageUrl: json['thumbnail_image_url'],
  );

  Map<String, dynamic> toJson() => {
    'pricing': pricing?.toJson(),
    'inventory': inventory?.toJson(),
    'id': id,
    'title': title,
    'slug': slug,
    'code': code,
    'description': description,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'exempt_vat': exemptVat,
    'has_variants': hasVariants,
    'is_default': isDefault,
    'shipping_duration_min': shippingDurationMin,
    'shipping_duration_max': shippingDurationMax,
    'shipping_duration_metric': shippingDurationMetric,
    'images': images.map((e) => e.toJson()).toList(),
    'variants': variants.map((e) => e.toJson()).toList(),
    'variant_combinations': variantCombinations.map((e) => e.toJson()).toList(),
    'medium_image_url': mediumImageUrl,
    'thumbnail_image_url': thumbnailImageUrl,
  };
}



/// ProductExtras submodel (currency info, etc.)
class ProductExtras {
  final String? currencyName;
  final String? currencyCode;

  ProductExtras({this.currencyName, this.currencyCode});

  factory ProductExtras.fromJson(Map<String, dynamic> json) => ProductExtras(
    currencyName: json['currency_name'],
    currencyCode: json['currency_code'],
  );

  Map<String, dynamic> toJson() => {
    'currency_name': currencyName,
    'currency_code': currencyCode,
  };
}
