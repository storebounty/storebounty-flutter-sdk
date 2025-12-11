// To parse this JSON data, do
//
//     final dashboardModel = storeModelFromMap(jsonString);

import 'dart:convert';
import '../common/hibernate_lazy_initializer.dart';

StoreModel storeModelFromMap(String str) => StoreModel.fromMap(json.decode(str));

String storeModelToMap(StoreModel data) => json.encode(data.toMap());

class StoreModel {
  String? status;
  int? code;
  String? message;
  String? timestamp;
  StoreData? data;

  StoreModel({
    this.status,
    this.code,
    this.message,
    this.timestamp,
    this.data,
  });

  factory StoreModel.fromMap(Map<String, dynamic> json) => StoreModel(
    status: json["status"],
    code: json["code"],
    message: json["message"],
    timestamp: json["timestamp"],
    data: json["data"] == null ? null : StoreData.fromMap(json["data"]),
  );

  Map<String, dynamic> toMap() => {
    "status": status,
    "code": code,
    "message": message,
    "timestamp": timestamp,
    "data": data?.toMap(),
  };
}

class StoreData {
  Store? info;
  StoreExtras? extras;

  StoreData({
    this.info,
    this.extras,
  });

  factory StoreData.fromMap(Map<String, dynamic> json) => StoreData(
    info: json["info"] == null ? null : Store.fromMap(json["info"]),
    extras: json["extras"] == null ? null : StoreExtras.fromMap(json["extras"]),
  );

  Map<String, dynamic> toMap() => {
    "info": info?.toMap(),
    "extras": extras?.toMap(),
  };
}

class StoreExtras {
  List<ExtrasCountry>? countries;

  StoreExtras({
    this.countries,
  });

  factory StoreExtras.fromMap(Map<String, dynamic> json) => StoreExtras(
    countries: json["countries"] == null ? [] : List<ExtrasCountry>.from(json["countries"]!.map((x) => ExtrasCountry.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "countries": countries == null ? [] : List<dynamic>.from(countries!.map((x) => x.toMap())),
  };
}

class ExtrasCountry {
  List<PurpleRegion>? regions;
  int? id;
  String? name;
  String? code;
  String? continent;

  ExtrasCountry({
    this.regions,
    this.id,
    this.name,
    this.code,
    this.continent,
  });

  factory ExtrasCountry.fromMap(Map<String, dynamic> json) => ExtrasCountry(
    regions: json["regions"] == null ? [] : List<PurpleRegion>.from(json["regions"]!.map((x) => PurpleRegion.fromMap(x))),
    id: json["id"],
    name: json["name"],
    code: json["code"],
    continent: json["continent"],
  );

  Map<String, dynamic> toMap() => {
    "regions": regions == null ? [] : List<dynamic>.from(regions!.map((x) => x.toMap())),
    "id": id,
    "name": name,
    "code": code,
    "continent": continent,
  };
}

class PurpleRegion {
  int? id;
  String? name;
  String? code;
  HibernateLazyInitializer? hibernateLazyInitializer;

  PurpleRegion({
    this.id,
    this.name,
    this.code,
    this.hibernateLazyInitializer,
  });

  factory PurpleRegion.fromMap(Map<String, dynamic> json) => PurpleRegion(
    id: json["id"],
    name: json["name"],
    code: json["code"],
    hibernateLazyInitializer: json["hibernateLazyInitializer"] == null ? null : HibernateLazyInitializer.fromMap(json["hibernateLazyInitializer"]),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "code": code,
    "hibernateLazyInitializer": hibernateLazyInitializer?.toMap(),
  };
}



class Store {
  List<Category>? categories;
  List<Brand>? brands;
  List<CollectionElement>? collections;
  List<dynamic>? outlets;
  List<Slider>? sliders;
  int? id;
  String? name;
  String? description;
  String? currencyCode;
  dynamic currencyName;
  String? subDomain;
  String? mode;
  String? address;
  double? vatPercent;
  dynamic baseUrl;
  dynamic logoKey;
  bool? applyVat;
  String? whatsappNumber;
  String? twitterUrl;
  dynamic shortUrl;
  String? facebookUrl;
  String? brandColor;
  String? instagramHandle;
  String? youtubeUrl;
  dynamic thumbnail;
  HomeGrid? homeGrid;
  List<PickupLocation>? pickupLocations;
  List<ShippingService>? shippingServices;
  List<PaymentGateway>? paymentGateways;

  Store({
    this.categories,
    this.brands,
    this.collections,
    this.outlets,
    this.sliders,
    this.id,
    this.name,
    this.description,
    this.currencyCode,
    this.currencyName,
    this.subDomain,
    this.mode,
    this.address,
    this.vatPercent,
    this.baseUrl,
    this.logoKey,
    this.applyVat,
    this.whatsappNumber,
    this.twitterUrl,
    this.shortUrl,
    this.facebookUrl,
    this.brandColor,
    this.instagramHandle,
    this.youtubeUrl,
    this.thumbnail,
    this.homeGrid,
    this.pickupLocations,
    this.shippingServices,
    this.paymentGateways,
  });

  factory Store.fromMap(Map<String, dynamic> json) => Store(
    categories: json["categories"] == null ? [] : List<Category>.from(json["categories"]!.map((x) => Category.fromMap(x))),
    brands: json["brands"] == null ? [] : List<Brand>.from(json["brands"]!.map((x) => Brand.fromMap(x))),
    collections: json["collections"] == null ? [] : List<CollectionElement>.from(json["collections"]!.map((x) => CollectionElement.fromMap(x))),
    outlets: json["outlets"] == null ? [] : List<dynamic>.from(json["outlets"]!.map((x) => x)),
    sliders: json["sliders"] == null ? [] : List<Slider>.from(json["sliders"]!.map((x) => Slider.fromMap(x))),
    id: json["id"],
    name: json["name"],
    description: json["description"],
    currencyCode: json["currency_code"],
    currencyName: json["currency_name"],
    subDomain: json["sub_domain"],
    mode: json["mode"],
    address: json["address"],
    vatPercent: json["vat_percent"]?.toDouble(),
    baseUrl: json["base_url"],
    logoKey: json["logo_key"],
    applyVat: json["apply_vat"],
    whatsappNumber: json["whatsapp_number"],
    twitterUrl: json["twitter_url"],
    shortUrl: json["short_url"],
    facebookUrl: json["facebook_url"],
    brandColor: json["brand_color"],
    instagramHandle: json["instagram_handle"],
    youtubeUrl: json["youtube_url"],
    thumbnail: json["thumbnail"],
    homeGrid: json["home_grid"] == null ? null : HomeGrid.fromMap(json["home_grid"]),
    pickupLocations: json["pickup_locations"] == null ? [] : List<PickupLocation>.from(json["pickup_locations"]!.map((x) => PickupLocation.fromMap(x))),
    shippingServices: json["shipping_services"] == null ? [] : List<ShippingService>.from(json["shipping_services"]!.map((x) => ShippingService.fromMap(x))),
    paymentGateways: json["payment_gateways"] == null ? [] : List<PaymentGateway>.from(json["payment_gateways"]!.map((x) => PaymentGateway.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "categories": categories == null ? [] : List<dynamic>.from(categories!.map((x) => x.toMap())),
    "brands": brands == null ? [] : List<dynamic>.from(brands!.map((x) => x.toMap())),
    "collections": collections == null ? [] : List<dynamic>.from(collections!.map((x) => x.toMap())),
    "outlets": outlets == null ? [] : List<dynamic>.from(outlets!.map((x) => x)),
    "sliders": sliders == null ? [] : List<dynamic>.from(sliders!.map((x) => x.toMap())),
    "id": id,
    "name": name,
    "description": description,
    "currency_code": currencyCode,
    "currency_name": currencyName,
    "sub_domain": subDomain,
    "mode": mode,
    "address": address,
    "vat_percent": vatPercent,
    "base_url": baseUrl,
    "logo_key": logoKey,
    "apply_vat": applyVat,
    "whatsapp_number": whatsappNumber,
    "twitter_url": twitterUrl,
    "short_url": shortUrl,
    "facebook_url": facebookUrl,
    "brand_color": brandColor,
    "instagram_handle": instagramHandle,
    "youtube_url": youtubeUrl,
    "thumbnail": thumbnail,
    "home_grid": homeGrid?.toMap(),
    "pickup_locations": pickupLocations == null ? [] : List<dynamic>.from(pickupLocations!.map((x) => x.toMap())),
    "shipping_services": shippingServices == null ? [] : List<dynamic>.from(shippingServices!.map((x) => x.toMap())),
    "payment_gateways": paymentGateways == null ? [] : List<dynamic>.from(paymentGateways!.map((x) => x.toMap())),
  };
}

class Brand {
  int? id;
  String? name;
  String? description;
  String? logoKey;
  String? baseUrl;

  Brand({
    this.id,
    this.name,
    this.description,
    this.logoKey,
    this.baseUrl,
  });

  factory Brand.fromMap(Map<String, dynamic> json) => Brand(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    logoKey: json["logoKey"],
    baseUrl: json["baseUrl"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "description": description,
    "logoKey": logoKey,
    "baseUrl": baseUrl,
  };
}

class Category {
  int? id;
  String? name;
  dynamic code;
  String? description;
  String? imageKey;
  String? baseUrl;
  int? productCount;

  Category({
    this.id,
    this.name,
    this.code,
    this.description,
    this.imageKey,
    this.baseUrl,
    this.productCount,
  });

  factory Category.fromMap(Map<String, dynamic> json) => Category(
    id: json["id"],
    name: json["name"],
    code: json["code"],
    description: json["description"],
    imageKey: json["imageKey"],
    baseUrl: json["baseUrl"],
    productCount: json["productCount"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "code": code,
    "description": description,
    "imageKey": imageKey,
    "baseUrl": baseUrl,
    "productCount": productCount,
  };
}

class CollectionElement {
  int? id;
  dynamic code;
  String? name;
  String? description;
  String? bannerKey;
  String? baseUrl;

  CollectionElement({
    this.id,
    this.code,
    this.name,
    this.description,
    this.bannerKey,
    this.baseUrl,
  });

  factory CollectionElement.fromMap(Map<String, dynamic> json) => CollectionElement(
    id: json["id"],
    code: json["code"],
    name: json["name"],
    description: json["description"],
    bannerKey: json["bannerKey"],
    baseUrl: json["baseUrl"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "code": code,
    "name": name,
    "description": description,
    "bannerKey": bannerKey,
    "baseUrl": baseUrl,
  };
}

class HomeGrid {
  dynamic totalItem;
  String? btnBgColor;
  bool? showBtn;
  dynamic titleClass;
  String? title;
  dynamic subtitleClass;
  dynamic btnStyles;
  dynamic prodTitleClass;
  dynamic subtitleStyles;
  String? productPriceTextColor;
  dynamic prodPriceClass;
  String? sectionType;
  int? id;
  String? btnText;
  String? subtitleColor;
  String? titleColor;
  HomeGridCollection? collection;
  dynamic prodTitleStyles;
  String? btnTextColor;
  dynamic prodPriceStyles;
  bool? showSubtitle;
  bool? showTitle;
  String? subtitle;
  dynamic titleStyles;
  dynamic productTitleColor;
  int? position;
  dynamic showRandomItems;
  dynamic btnClass;

  HomeGrid({
    this.totalItem,
    this.btnBgColor,
    this.showBtn,
    this.titleClass,
    this.title,
    this.subtitleClass,
    this.btnStyles,
    this.prodTitleClass,
    this.subtitleStyles,
    this.productPriceTextColor,
    this.prodPriceClass,
    this.sectionType,
    this.id,
    this.btnText,
    this.subtitleColor,
    this.titleColor,
    this.collection,
    this.prodTitleStyles,
    this.btnTextColor,
    this.prodPriceStyles,
    this.showSubtitle,
    this.showTitle,
    this.subtitle,
    this.titleStyles,
    this.productTitleColor,
    this.position,
    this.showRandomItems,
    this.btnClass,
  });

  factory HomeGrid.fromMap(Map<String, dynamic> json) => HomeGrid(
    totalItem: json["total_item"],
    btnBgColor: json["btn_bg_color"],
    showBtn: json["show_btn"],
    titleClass: json["title_class"],
    title: json["title"],
    subtitleClass: json["subtitle_class"],
    btnStyles: json["btn_styles"],
    prodTitleClass: json["prod_title_class"],
    subtitleStyles: json["subtitle_styles"],
    productPriceTextColor: json["product_price_text_color"],
    prodPriceClass: json["prod_price_class"],
    sectionType: json["section_type"],
    id: json["id"],
    btnText: json["btn_text"],
    subtitleColor: json["subtitle_color"],
    titleColor: json["title_color"],
    collection: json["collection"] == null ? null : HomeGridCollection.fromMap(json["collection"]),
    prodTitleStyles: json["prod_title_styles"],
    btnTextColor: json["btn_text_color"],
    prodPriceStyles: json["prod_price_styles"],
    showSubtitle: json["show_subtitle"],
    showTitle: json["show_title"],
    subtitle: json["subtitle"],
    titleStyles: json["title_styles"],
    productTitleColor: json["product_title_color"],
    position: json["position"],
    showRandomItems: json["show_random_items"],
    btnClass: json["btn_class"],
  );

  Map<String, dynamic> toMap() => {
    "total_item": totalItem,
    "btn_bg_color": btnBgColor,
    "show_btn": showBtn,
    "title_class": titleClass,
    "title": title,
    "subtitle_class": subtitleClass,
    "btn_styles": btnStyles,
    "prod_title_class": prodTitleClass,
    "subtitle_styles": subtitleStyles,
    "product_price_text_color": productPriceTextColor,
    "prod_price_class": prodPriceClass,
    "section_type": sectionType,
    "id": id,
    "btn_text": btnText,
    "subtitle_color": subtitleColor,
    "title_color": titleColor,
    "collection": collection?.toMap(),
    "prod_title_styles": prodTitleStyles,
    "btn_text_color": btnTextColor,
    "prod_price_styles": prodPriceStyles,
    "show_subtitle": showSubtitle,
    "show_title": showTitle,
    "subtitle": subtitle,
    "title_styles": titleStyles,
    "product_title_color": productTitleColor,
    "position": position,
    "show_random_items": showRandomItems,
    "btn_class": btnClass,
  };
}

class HomeGridCollection {
  dynamic thumbnail;
  dynamic code;
  String? name;
  dynamic baseUrl;
  dynamic bannerKey;
  int? id;

  HomeGridCollection({
    this.thumbnail,
    this.code,
    this.name,
    this.baseUrl,
    this.bannerKey,
    this.id,
  });

  factory HomeGridCollection.fromMap(Map<String, dynamic> json) => HomeGridCollection(
    thumbnail: json["thumbnail"],
    code: json["code"],
    name: json["name"],
    baseUrl: json["base_url"],
    bannerKey: json["banner_key"],
    id: json["id"],
  );

  Map<String, dynamic> toMap() => {
    "thumbnail": thumbnail,
    "code": code,
    "name": name,
    "base_url": baseUrl,
    "banner_key": bannerKey,
    "id": id,
  };
}

class PaymentGateway {
  String? name;
  String? logo;
  bool? validated;
  double? percent;
  dynamic surcharge;
  String? publicKey;
  dynamic cappedAt;
  bool? isDefault;
  bool? passCharges;
  String? status;

  PaymentGateway({
    this.name,
    this.logo,
    this.validated,
    this.percent,
    this.surcharge,
    this.publicKey,
    this.cappedAt,
    this.isDefault,
    this.passCharges,
    this.status,
  });

  factory PaymentGateway.fromMap(Map<String, dynamic> json) => PaymentGateway(
    name: json["name"],
    logo: json["logo"],
    validated: json["validated"],
    percent: json["percent"]?.toDouble(),
    surcharge: json["surcharge"],
    publicKey: json["public_key"],
    cappedAt: json["capped_at"],
    isDefault: json["is_default"],
    passCharges: json["pass_charges"],
    status: json["status"],
  );

  Map<String, dynamic> toMap() => {
    "name": name,
    "logo": logo,
    "validated": validated,
    "percent": percent,
    "surcharge": surcharge,
    "public_key": publicKey,
    "capped_at": cappedAt,
    "is_default": isDefault,
    "pass_charges": passCharges,
    "status": status,
  };
}

class PickupLocation {
  String? street2;
  String? city;
  String? street1;
  int? regionId;
  int? id;
  int? countryId;
  dynamic googlePlaceId;
  String? name;
  int? status;

  PickupLocation({
    this.street2,
    this.city,
    this.street1,
    this.regionId,
    this.id,
    this.countryId,
    this.googlePlaceId,
    this.name,
    this.status,
  });

  factory PickupLocation.fromMap(Map<String, dynamic> json) => PickupLocation(
    street2: json["street_2"],
    city: json["city"],
    street1: json["street_1"],
    regionId: json["region_id"],
    id: json["id"],
    countryId: json["country_id"],
    googlePlaceId: json["google_place_id"],
    name: json["name"],
    status: json["status"],
  );

  Map<String, dynamic> toMap() => {
    "street_2": street2,
    "city": city,
    "street_1": street1,
    "region_id": regionId,
    "id": id,
    "country_id": countryId,
    "google_place_id": googlePlaceId,
    "name": name,
    "status": status,
  };
}

class ShippingService {
  int? id;
  List<ShippingServiceCountry>? countries;
  String? name;
  String? info;
  bool? active;
  bool? allowsPod;
  dynamic logoKey;
  dynamic baseUrl;

  ShippingService({
    this.id,
    this.countries,
    this.name,
    this.info,
    this.active,
    this.allowsPod,
    this.logoKey,
    this.baseUrl,
  });

  factory ShippingService.fromMap(Map<String, dynamic> json) => ShippingService(
    id: json["id"],
    countries: json["countries"] == null ? [] : List<ShippingServiceCountry>.from(json["countries"]!.map((x) => ShippingServiceCountry.fromMap(x))),
    name: json["name"],
    info: json["info"],
    active: json["active"],
    allowsPod: json["allows_pod"],
    logoKey: json["logo_key"],
    baseUrl: json["base_url"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "countries": countries == null ? [] : List<dynamic>.from(countries!.map((x) => x.toMap())),
    "name": name,
    "info": info,
    "active": active,
    "allows_pod": allowsPod,
    "logo_key": logoKey,
    "base_url": baseUrl,
  };
}

class ShippingServiceCountry {
  int? id;
  String? name;
  String? code;
  List<FluffyRegion>? regions;

  ShippingServiceCountry({
    this.id,
    this.name,
    this.code,
    this.regions,
  });

  factory ShippingServiceCountry.fromMap(Map<String, dynamic> json) => ShippingServiceCountry(
    id: json["id"],
    name: json["name"],
    code: json["code"],
    regions: json["regions"] == null ? [] : List<FluffyRegion>.from(json["regions"]!.map((x) => FluffyRegion.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "code": code,
    "regions": regions == null ? [] : List<dynamic>.from(regions!.map((x) => x.toMap())),
  };
}

class FluffyRegion {
  int? id;
  String? name;
  String? code;
  bool? active;
  bool? singlePricing;
  bool? freeShipping;
  bool? allowsPod;
  dynamic baseCost;
  dynamic handlingCost;
  dynamic costPerMetric;
  String? costMetric;
  dynamic durationMin;
  dynamic durationMax;
  String? durationMetric;
  List<LocalArea>? localAreas;

  FluffyRegion({
    this.id,
    this.name,
    this.code,
    this.active,
    this.singlePricing,
    this.freeShipping,
    this.allowsPod,
    this.baseCost,
    this.handlingCost,
    this.costPerMetric,
    this.costMetric,
    this.durationMin,
    this.durationMax,
    this.durationMetric,
    this.localAreas,
  });

  factory FluffyRegion.fromMap(Map<String, dynamic> json) => FluffyRegion(
    id: json["id"],
    name: json["name"],
    code: json["code"],
    active: json["active"],
    singlePricing: json["single_pricing"],
    freeShipping: json["free_shipping"],
    allowsPod: json["allows_pod"],
    baseCost: json["base_cost"],
    handlingCost: json["handling_cost"],
    costPerMetric: json["cost_per_metric"],
    costMetric: json["cost_metric"],
    durationMin: json["duration_min"],
    durationMax: json["duration_max"],
    durationMetric: json["duration_metric"],
    localAreas: json["local_areas"] == null ? [] : List<LocalArea>.from(json["local_areas"]!.map((x) => LocalArea.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "code": code,
    "active": active,
    "single_pricing": singlePricing,
    "free_shipping": freeShipping,
    "allows_pod": allowsPod,
    "base_cost": baseCost,
    "handling_cost": handlingCost,
    "cost_per_metric": costPerMetric,
    "cost_metric": costMetric,
    "duration_min": durationMin,
    "duration_max": durationMax,
    "duration_metric": durationMetric,
    "local_areas": localAreas == null ? [] : List<dynamic>.from(localAreas!.map((x) => x.toMap())),
  };
}

class LocalArea {
  int? id;
  String? name;
  String? code;
  bool? active;
  bool? freeShipping;
  bool? allowsPod;
  dynamic baseCost;
  dynamic handlingCost;
  dynamic costPerMetric;
  String? costMetric;
  dynamic durationMin;
  dynamic durationMax;
  String? durationMetric;

  LocalArea({
    this.id,
    this.name,
    this.code,
    this.active,
    this.freeShipping,
    this.allowsPod,
    this.baseCost,
    this.handlingCost,
    this.costPerMetric,
    this.costMetric,
    this.durationMin,
    this.durationMax,
    this.durationMetric,
  });

  factory LocalArea.fromMap(Map<String, dynamic> json) => LocalArea(
    id: json["id"],
    name: json["name"],
    code: json["code"],
    active: json["active"],
    freeShipping: json["free_shipping"],
    allowsPod: json["allows_pod"],
    baseCost: json["base_cost"],
    handlingCost: json["handling_cost"],
    costPerMetric: json["cost_per_metric"],
    costMetric: json["cost_metric"],
    durationMin: json["duration_min"],
    durationMax: json["duration_max"],
    durationMetric: json["duration_metric"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "name": name,
    "code": code,
    "active": active,
    "free_shipping": freeShipping,
    "allows_pod": allowsPod,
    "base_cost": baseCost,
    "handling_cost": handlingCost,
    "cost_per_metric": costPerMetric,
    "cost_metric": costMetric,
    "duration_min": durationMin,
    "duration_max": durationMax,
    "duration_metric": durationMetric,
  };
}

class Slider {
  int? id;
  String? title;
  String? subtitle;
  dynamic bgColor;
  bool? showTitle;
  bool? showSubtitle;
  double? imageOpacity;
  dynamic mediaKey;
  String? baseUrl;
  String? titleColor;
  String? subtitleColor;
  String? mediumImageUrl;

  Slider({
    this.id,
    this.title,
    this.subtitle,
    this.bgColor,
    this.showTitle,
    this.showSubtitle,
    this.imageOpacity,
    this.mediaKey,
    this.baseUrl,
    this.titleColor,
    this.subtitleColor,
    this.mediumImageUrl
  });

  factory Slider.fromMap(Map<String, dynamic> json) => Slider(
    id: json["id"],
    title: json["title"],
    subtitle: json["subtitle"],
    bgColor: json["bgColor"],
    showTitle: json["showTitle"],
    showSubtitle: json["showSubtitle"],
    imageOpacity: json["imageOpacity"]?.toDouble(),
    mediaKey: json["mediaKey"],
    baseUrl: json["baseUrl"],
    titleColor: json["titleColor"],
    subtitleColor: json["subtitleColor"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "title": title,
    "subtitle": subtitle,
    "bgColor": bgColor,
    "showTitle": showTitle,
    "showSubtitle": showSubtitle,
    "imageOpacity": imageOpacity,
    "mediaKey": mediaKey,
    "baseUrl": baseUrl,
    "titleColor": titleColor,
    "subtitleColor": subtitleColor,
  };
}


