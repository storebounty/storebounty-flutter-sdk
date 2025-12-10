// To parse this JSON data, do
//
//     final addressModel = addressModelFromJson(jsonString);

import 'dart:convert';

AddressModel addressModelFromJson(String str) => AddressModel.fromJson(json.decode(str));

String addressModelToJson(AddressModel data) => json.encode(data.toJson());

class AddressModel {
    String status;
    int code;
    String message;
    AddressData data;

    AddressModel({
        required this.status,
        required this.code,
        required this.message,
        required this.data,
    });

    factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
        status: json["status"],
        code: json["code"],
        message: json["message"],
        data: AddressData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "code": code,
        "message": message,
        "data": data.toJson(),
    };
}

class AddressData {
    List<Address> addresses;

    AddressData({
        required this.addresses,
    });

    factory AddressData.fromJson(Map<String, dynamic> json) => AddressData(
        addresses: List<Address>.from(json["addresses"].map((x) => Address.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "addresses": List<dynamic>.from(addresses.map((x) => x.toJson())),
    };
}

class Address {
    int id;
    String firstName;
    String lastName;
    String phone;
    String email;
    String address;
    String city;
    String postCode;
    String landmark;
    bool isDefault;
    String altPhone;
    String countryCode;
    String regionCode;
    String localAreaCode;
    String googlePlaceId;
    String googleMapSearchPayload;

    Address({
        required this.id,
        required this.firstName,
        required this.lastName,
        required this.phone,
        required this.email,
        required this.address,
        required this.city,
        required this.postCode,
        required this.landmark,
        required this.isDefault,
        required this.altPhone,
        required this.countryCode,
        required this.regionCode,
        required this.localAreaCode,
        required this.googlePlaceId,
        required this.googleMapSearchPayload,
    });

    factory Address.fromJson(Map<String, dynamic> json) => Address(
        id: json["id"],
        firstName: json["first_name"],
        lastName: json["last_name"],
        phone: json["phone"],
        email: json["email"],
        address: json["address"],
        city: json["city"],
        postCode: json["post_code"],
        landmark: json["landmark"],
        isDefault: json["is_default"],
        altPhone: json["alt_phone"],
        countryCode: json["country_code"],
        regionCode: json["region_code"],
        localAreaCode: json["local_area_code"],
        googlePlaceId: json["google_place_id"],
        googleMapSearchPayload: json["google_map_search_payload"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "first_name": firstName,
        "last_name": lastName,
        "phone": phone,
        "email": email,
        "address": address,
        "city": city,
        "post_code": postCode,
        "landmark": landmark,
        "is_default": isDefault,
        "alt_phone": altPhone,
        "country_code": countryCode,
        "region_code": regionCode,
        "local_area_code": localAreaCode,
        "google_place_id": googlePlaceId,
        "google_map_search_payload": googleMapSearchPayload,
    };
}
