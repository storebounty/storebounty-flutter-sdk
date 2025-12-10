// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
    int id;
    String email;
    String phone;
    String status;
    String role;
    List<dynamic> groups;
    Attributes attributes;
    String firstName;
    String lastName;
    String businessCode;
    bool emailVerified;
    bool phoneVerified;
    String createdAt;
    dynamic chatRoomId;

    UserModel({
        required this.id,
        required this.email,
        required this.phone,
        required this.status,
        required this.role,
        required this.groups,
        required this.attributes,
        required this.firstName,
        required this.lastName,
        required this.businessCode,
        required this.emailVerified,
        required this.phoneVerified,
        required this.createdAt,
        required this.chatRoomId,
    });

    factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json["id"],
        email: json["email"],
        phone: json["phone"],
        status: json["status"],
        role: json["role"],
        groups: List<dynamic>.from(json["groups"].map((x) => x)),
        attributes: Attributes.fromJson(json["attributes"]),
        firstName: json["first_name"],
        lastName: json["last_name"],
        businessCode: json["business_code"],
        emailVerified: json["email_verified"],
        phoneVerified: json["phone_verified"],
        createdAt: json["created_at"],
        chatRoomId: json["chat_room_id"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "email": email,
        "phone": phone,
        "status": status,
        "role": role,
        "groups": List<dynamic>.from(groups.map((x) => x)),
        "attributes": attributes.toJson(),
        "first_name": firstName,
        "last_name": lastName,
        "business_code": businessCode,
        "email_verified": emailVerified,
        "phone_verified": phoneVerified,
        "created_at": createdAt,
        "chat_room_id": chatRoomId,
    };
}

class Attributes {
    Attributes();

    factory Attributes.fromJson(Map<String, dynamic> json) => Attributes(
    );

    Map<String, dynamic> toJson() => {
    };
}
