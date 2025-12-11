import 'dart:convert';
import 'dart:io';

import 'package:intl/intl.dart';
import 'package:storebounty_sdk/src/services/store_service.dart';
import 'package:storebounty_sdk/storebounty_sdk.dart';

class CartService {
  final HttpClient _client;
  final Cache<String>? _dataCache;
  final Logger _logger;
  final StoreService _storeService;

  CartService({required HttpClient client, Cache<String>? dataCache, Logger? logger, required StoreService storeService})
    : _client = client,
      _dataCache = dataCache,
      _logger = logger ?? Logger(),
      _storeService = storeService;

  Future addItemsToCart(CartModel value) async {
    try {

      var savedCart = await _dataCache!.get("cartItems");

      var store = await _storeService.getStore();

      var vatAmount = store!.info!.vatPercent!;
      //check if vat should be applied
      var applyVat = store.info!.applyVat!;

      List<CartModel> cartItems = [];

      if (savedCart == null) {
      } else {
        var data = jsonDecode(savedCart);

        for (var map in data) {
          CartModel cart = CartModel.fromJson(Map<String, dynamic>.from(map));
          cartItems.add(cart);
        }
      }

      if (value.variants!.isEmpty) {
        CartModel? cartItemGotten;

        for (var i = 0; i < cartItems.length; i++) {
          if (cartItems[i].productId == value.productId) {
            cartItemGotten = cartItems[i];
            // return;
          }
        }

        if (cartItemGotten != null) {
          cartItemGotten.quantity = cartItemGotten.quantity! + 1;

          //calculate price
          var totalPrice = cartItemGotten.quantity! * cartItemGotten.price!;
          cartItemGotten.priceNoVat = totalPrice;

          //check if vat should be added
          if (applyVat == true) {
            //check if vat should be applied to the product
            if (cartItemGotten.exemptVat == false) {
              var vatAmountCalc = totalPrice * (vatAmount / 100);
              cartItemGotten.totalPrice = vatAmountCalc + totalPrice;
            }
          } else {
            cartItemGotten.totalPrice = totalPrice.toDouble();
          }

          _dataCache.set("cartItems", jsonEncode(cartItems));
        } else {
          //calculate price
          var totalPrice = value.quantity! * value.price!;

          //check if vat should be added

          value.priceNoVat = totalPrice;

          if (applyVat == true) {
            //check if vat should be applied to the product
            if (value.exemptVat == false) {
              var vatAmountCalc = totalPrice * (vatAmount / 100);
              value.totalPrice = vatAmountCalc + totalPrice;
            }
          } else {
            value.totalPrice = totalPrice;
          }
          cartItems.add(value);

          _dataCache.set("cartItems", jsonEncode(cartItems));
        }
      } else {
        CartModel? cartItemGotten;

        for (var i = 0; i < cartItems.length; i++) {
          if (cartItems[i].productId == value.productId &&
              cartItems[i].variants![0].combinationId ==
                  value.variants![0].combinationId) {
            cartItemGotten = cartItems[i];
            // return;
          }
        }

        if (cartItemGotten != null) {
          cartItemGotten.quantity = cartItemGotten.quantity! + 1;
          cartItemGotten.variants![0].quantity =
              cartItemGotten.variants![0].quantity! + 1;

          //calculate price
          var totalPrice = cartItemGotten.quantity! * cartItemGotten.price!;

          cartItemGotten.priceNoVat = totalPrice;

          //check if vat should be applied
          if (applyVat == true) {
            //check if vat should be applied to the product
            if (cartItemGotten.exemptVat == false) {
              var vatAmountCalc = totalPrice * (vatAmount / 100);
              cartItemGotten.totalPrice = vatAmountCalc + totalPrice;
            }
          } else {
            cartItemGotten.totalPrice = totalPrice;
          }

          _dataCache.set("cartItems", jsonEncode(cartItems));
        } else {
          //calculate price
          var totalPrice = value.quantity! * value.price!;

          value.priceNoVat = totalPrice;

          //check if vat should be added
          if (applyVat == true) {
            //check if vat should be applied to the product
            if (value.exemptVat == false) {
              var vatAmountCalc = totalPrice * (vatAmount / 100);
              value.totalPrice = vatAmountCalc + totalPrice;
            }
          } else {
            value.totalPrice = totalPrice;
          }

          cartItems.add(value);
          _dataCache.set("cartItems", jsonEncode(cartItems));
        }
      }
      return {"status": true, "message": "Item added successfully"};
    } catch (e) {
      return {"status": false, "message": "Item not added"};
    }
  }

  Future<List<CartModel>> getCartItems() async {
    List<CartModel> cartItems = [];

    var savedCart = await _dataCache!.get("cartItems");

    if (savedCart == null) return <CartModel>[];

    var data = jsonDecode(savedCart);

    for (var map in data) {
      CartModel cart = CartModel.fromJson(Map<String, dynamic>.from(map));
      cartItems.add(cart);
    }

    return cartItems;
  }

  deleteItemFromCart(CartModel value) async {
    try {

      var savedCart = await _dataCache!.get("cartItems");

      var store = await _storeService.getStore();

      List<CartModel> cartItems = [];

      if (savedCart == null) {
      } else {
        var data = jsonDecode(savedCart);

        for (var map in data) {
          CartModel cart = CartModel.fromJson(Map<String, dynamic>.from(map));
          cartItems.add(cart);
        }
      }

      if (value.variants!.isNotEmpty) {
        CartModel? cartItemGotten;

        for (var i = 0; i < cartItems.length; i++) {
          if (cartItems[i].productId == value.productId &&
              cartItems[i].variants![0].combinationId ==
                  value.variants![0].combinationId) {
            cartItemGotten = cartItems[i];
          }
        }

        cartItems.remove(cartItemGotten);
      } else {
        CartModel? cartItemGotten;
        for (var i = 0; i < cartItems.length; i++) {
          if (cartItems[i].productId == value.productId) {
            cartItemGotten = cartItems[i];
          }
        }

        cartItems.remove(cartItemGotten);
      }

      _dataCache.set("cartItems", jsonEncode(cartItems));

      return {"status": true, "message": "Item deleted successfully"};
    } catch (e) {
      return {"status": true, "message": "Deleting item failed"};
    }
  }

  Future minusItemsToCart(CartModel value) async {
    try {

      var savedCart = await _dataCache!.get("cartItems");

      var store = await _storeService.getStore();

      var vatAmount = store!.info!.vatPercent!;
      //check if vat should be applied
      var applyVat = store.info!.applyVat!;

      List<CartModel> cartItems = [];

      if (savedCart == null) {
      } else {
        var data = jsonDecode(savedCart);

        for (var map in data) {
          CartModel cart = CartModel.fromJson(Map<String, dynamic>.from(map));
          cartItems.add(cart);
        }
      }

      if (value.quantity == 1) {
        return;
      }

      if (value.variants!.isEmpty) {
        CartModel? cartItemGotten;

        for (var i = 0; i < cartItems.length; i++) {
          if (cartItems[i].productId == value.productId) {
            cartItemGotten = cartItems[i];
          }
        }

        if (cartItemGotten != null) {
          cartItemGotten.quantity = cartItemGotten.quantity! - 1;

          //calculate price
          var totalPrice = cartItemGotten.quantity! * cartItemGotten.price!;
          cartItemGotten.priceNoVat = totalPrice;
          //check if vat should be applied

          if (applyVat == true) {
            //check if vat should be applied to the product
            if (cartItemGotten.exemptVat == false) {
              var vatAmountCalc = totalPrice * (vatAmount / 100);
              cartItemGotten.totalPrice = vatAmountCalc + totalPrice;
            }
          } else {
            cartItemGotten.totalPrice = totalPrice;
          }

          _dataCache.set("cartItems", jsonEncode(cartItems));
        }
      } else {
        CartModel? cartItemGotten;

        for (var i = 0; i < cartItems.length; i++) {
          if (cartItems[i].productId == value.productId &&
              cartItems[i].variants![0].combinationId ==
                  value.variants![0].combinationId) {
            cartItemGotten = cartItems[i];
            // return;
          }
        }

        if (cartItemGotten != null) {
          cartItemGotten.quantity = cartItemGotten.quantity! - 1;
          cartItemGotten.variants![0].quantity =
              cartItemGotten.variants![0].quantity! - 1;

          //calculate price
          var totalPrice = cartItemGotten.quantity! * cartItemGotten.price!;

          //check if vat should be applied

          if (applyVat == true) {
            //check if vat should be applied to the product
            if (cartItemGotten.exemptVat == false) {
              var vatAmountCalc = totalPrice * (vatAmount / 100);
              cartItemGotten.totalPrice = vatAmountCalc + totalPrice;
            }
          } else {
            cartItemGotten.totalPrice = totalPrice;
          }

          _dataCache.set("cartItems", jsonEncode(cartItems));
        }
      }

      return {"status": true, "message": "Item quantity reduced"};
    } catch (e) {
      return {"status": false, "message": "Item quantity reduction failed"};
    }
  }

  Future checkIfItemExistInCart() async {
    List<CartModel> cartItems = [];

    var savedCart = await _dataCache!.get("cartItems");

    if (savedCart == null) return <CartModel>[];

    var data = jsonDecode(savedCart);

    for (var map in data) {
      CartModel cart = CartModel.fromJson(Map<String, dynamic>.from(map));
      cartItems.add(cart);
    }
    
    return cartItems;
  }

  Future calculateTotals() async {
    var store = await _storeService.getStore();

    List<CartModel> cartItems = [];

    var savedCart = await _dataCache!.get("cartItems");

    if (savedCart == null) return <CartModel>[];

    var data = jsonDecode(savedCart);

    for (var map in data) {
      CartModel cart = CartModel.fromJson(Map<String, dynamic>.from(map));
      cartItems.add(cart);
    }

    var prices = [];
    var pricesNoVat = [];
    var cartTotal = 0.0;
    var cartTotalWithoutVat = 0.0;

    for (var i = 0; i < cartItems.length; i++) {
      prices.add(cartItems[i].totalPrice);
    }

    for (int i = 0; i < prices.length; i++) {
      cartTotal += prices[i];
    }

    for (var i = 0; i < cartItems.length; i++) {
      pricesNoVat.add(cartItems[i].priceNoVat);
    }

    for (int i = 0; i < pricesNoVat.length; i++) {
      cartTotalWithoutVat += pricesNoVat[i];
    }

    final dashNot = store!;

    var vatRate = 0.0;

    if (dashNot?.info?.applyVat == false) {
      vatRate = 0.0;
    } else {
      var total = cartTotalWithoutVat;

      vatRate = total * (dashNot!.info!.vatPercent! / 100);
    }

    var discountData = await _dataCache.get("discount");

    var discountAmount = 0.0;

    if (discountData == null) {
      discountAmount = 0.0;
    } else {
      var data = jsonDecode(discountData);

      if (data['data']['discount']['is_running'] == true) {
        if (data['data']['discount']['target'] == "VOL") {
          if (cartTotal >= data['data']['discount']['value']) {
            discountAmount = data['data']['discount']['value'];
          } else {
            discountAmount = 0.0;
          }
        } else {}
      } else {
        discountAmount = 0.0;
      }
    }

    //calculate delivery fee

    var deliveryFeeSum = 0.0;
    var qty = 0.0;

    for (var i = 0; i < cartItems.length; i++) {
      if (cartItems[i].deliveryRequired == true) {
        var amountPerOneQty =
            cartItems[i].weightUnit == "gram"
                ? cartItems[i].weight! / 1000
                : cartItems[i].weight;

        deliveryFeeSum += amountPerOneQty! * cartItems[i].quantity!;
        qty += cartItems[i].quantity!;
      }
    }


    return {
      "subtotal": cartTotalWithoutVat.toString(),
      "total": (cartTotal - discountAmount),
      "vat": vatRate,
      "discount": discountAmount,
      "delivery": deliveryFeeSum,
      "deliveryQty": qty,
      "allDigital": deliveryFeeSum > 0 ? false : true,
      "currency": getCurrencySymbol(store?.info?.currencyCode ?? "NGN"),
    };
  }

  static String getCurrencySymbol(String? amount) {
    var format = NumberFormat.simpleCurrency(
      locale: Platform.localeName,
      name: amount,
    );
    return format.currencySymbol;
  }

  Future validateDiscountCode(discountCode) async {
    try {
      final configData = await StoreBountySDK.instance.readJsonFromRoot();

      final endpoint = "/marketplace/v1/mobile/${configData['STORE_ID']}/discounts/validate?code=$discountCode";
      _logger.info("API Call URL: ${_client.baseUrl}$endpoint");
      
      final response = await _client.send(
        method: HttpMethod.get,
        endpoint: endpoint,
      );


    if (_dataCache != null) {
        _saveDiscount(response);
      }

      _logger.success("AuthService → forgotPassword() success");
      return response;
    } on NetworkException catch (e) {
      _logger.error("AuthService → forgotPassword() failed: ${e.message}");
      rethrow;
    } catch (e) {
      _logger.error("AuthService → Unexpected forgot password error");
      throw NetworkException(message: "Unexpected forgot password error");
    }
  }

  Future _saveDiscount(discountVal) async {
    await _dataCache!.set("discount", discountVal);
  }

  Future resetDiscountCode() async {
    _dataCache!.remove("discount");
  }

  Future clearCartItems() async {
    await _dataCache!.remove("cartItems");
    _dataCache.remove("discount");
  }

  Future<bool> checkIfItemIsInCart({required int productId}) async {
    List<CartModel> cartItems = [];

    var savedCart = await _dataCache!.get("cartItems");

    if (savedCart == null) return false;

    var data = jsonDecode(savedCart);

    for (var map in data) {
      CartModel cart = CartModel.fromJson(Map<String, dynamic>.from(map));
      cartItems.add(cart);
    }

    for (var i = 0; i < cartItems.length; i++) {
      if (cartItems[i].productId == productId) {
        return true;
      }
    }
    return false;
  }
}
