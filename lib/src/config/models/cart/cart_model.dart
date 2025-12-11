// To parse this JSON data, do
//
//     final cartModel = cartModelFromJson(jsonString);

import 'dart:convert';

CartModel cartModelFromJson(String str) => CartModel.fromJson(json.decode(str));

String cartModelToJson(CartModel data) => json.encode(data.toJson());

class CartModel {
  int? productId;
  double? price;
  double? priceNoVat;
  String? title;
  String? image;
  int? quantity;
  List<CartVariant>? variants;
  int? totalItem;
  bool? exemptVat;
  double? totalPrice;
  bool? deliveryRequired;
  double? weight;
  String? weightUnit;

  CartModel(
      {this.productId,
      this.price,
      this.priceNoVat,
      this.title,
      this.image,
      this.quantity,
      this.variants,
      this.totalItem,
      this.exemptVat,
      this.totalPrice,
      this.deliveryRequired,
      this.weight,
      this.weightUnit});

  factory CartModel.fromJson(Map<String, dynamic> json) => CartModel(
      productId: json["product_id"],
      price: json["price"]?.toDouble(),
      priceNoVat: json["priceNoVat"]?.toDouble(),
      title: json["title"],
      image: json["image"],
      quantity: json["quantity"],
      variants: json["variants"] == null
          ? []
          : List<CartVariant>.from(
              json["variants"]!.map((x) => CartVariant.fromJson(x))),
      totalItem: json["totalItem"],
      exemptVat: json["exemptVat"],
      totalPrice: json["totalPrice"]?.toDouble(),
      deliveryRequired: json["deliveryRequired"],
      weight: json["weight"]?.toDouble(),
      weightUnit: json["weightUnit"]);

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "price": price,
        "priceNoVat": priceNoVat,
        "title": title,
        "image": image,
        "quantity": quantity,
        "variants": variants == null
            ? []
            : List<dynamic>.from(variants!.map((x) => x.toJson())),
        "totalItem": totalItem,
        "exemptVat": exemptVat,
        "totalPrice": totalPrice,
        "deliveryRequired": deliveryRequired,
        "weight": weight,
        "weightUnit": weightUnit
      };
}

class CartVariant {
  int? combinationId;
  int? quantity;
  List<Option>? options;

  CartVariant({
    this.combinationId,
    this.quantity,
    this.options,
  });

  factory CartVariant.fromJson(Map<String, dynamic> json) => CartVariant(
        combinationId: json["combination_id"],
        quantity: json["quantity"],
        options: json["options"] == null
            ? []
            : List<Option>.from(
                json["options"]!.map((x) => Option.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "combination_id": combinationId,
        "quantity": quantity,
        "options": options == null
            ? []
            : List<dynamic>.from(options!.map((x) => x.toJson())),
      };
}

class Option {
  String? name;
  String? option;

  Option({
    this.name,
    this.option,
  });

  factory Option.fromJson(Map<String, dynamic> json) => Option(
        name: json["name"],
        option: json["option"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "option": option,
      };
}
