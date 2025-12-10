// To parse this JSON data, do
//
//     final assetModel = assetModelFromJson(jsonString);

import 'dart:convert';

AssetModel assetModelFromJson(String str) => AssetModel.fromJson(json.decode(str));

String assetModelToJson(AssetModel data) => json.encode(data.toJson());

class AssetModel {
    int code;
    String timestamp;
    ImageData data;

    AssetModel({
        required this.code,
        required this.timestamp,
        required this.data,
    });

    factory AssetModel.fromJson(Map<String, dynamic> json) => AssetModel(
        code: json["code"],
        timestamp: json["timestamp"],
        data: ImageData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "code": code,
        "timestamp": timestamp,
        "data": data.toJson(),
    };
}

class ImageData {
    ImageContent content;

    ImageData({
        required this.content,
    });

    factory ImageData.fromJson(Map<String, dynamic> json) => ImageData(
        content: ImageContent.fromJson(json["content"]),
    );

    Map<String, dynamic> toJson() => {
        "content": content.toJson(),
    };
}

class ImageContent {
    Map<String, dynamic> images;

    ImageContent({
        required this.images,
    });

    factory ImageContent.fromJson(Map<String, dynamic> json) => ImageContent(
        images: Map<String, dynamic>.from(json),
    );

    Map<String, dynamic> toJson() => images;
}


