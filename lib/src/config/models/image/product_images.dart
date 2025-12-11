// To parse this JSON data, do
//
//     final productImages = productImagesFromJson(jsonString);

import 'dart:convert';

ProductImages productImagesFromJson(String str) => ProductImages.fromJson(json.decode(str));

String productImagesToJson(ProductImages data) => json.encode(data.toJson());

class ProductImages {
    int code;
    String timestamp;
    ProductImagesData data;

    ProductImages({
        required this.code,
        required this.timestamp,
        required this.data,
    });

    factory ProductImages.fromJson(Map<String, dynamic> json) => ProductImages(
        code: json["code"],
        timestamp: json["timestamp"],
        data: ProductImagesData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "code": code,
        "timestamp": timestamp,
        "data": data.toJson(),
    };
}

class ProductImagesData {
    List<ProductImagesList> content;

    ProductImagesData({
        required this.content,
    });

    factory ProductImagesData.fromJson(Map<String, dynamic> json) => ProductImagesData(
        content: List<ProductImagesList>.from(json["content"].map((x) => ProductImagesList.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "content": List<dynamic>.from(content.map((x) => x.toJson())),
    };
}

class ProductImagesList {
    int mediaId;
    String url;
    dynamic ext;
    String fileName;
    String fileSize;
    String rawFileSize;
    String rawFileDimension;

    ProductImagesList({
        required this.mediaId,
        required this.url,
        required this.ext,
        required this.fileName,
        required this.fileSize,
        required this.rawFileSize,
        required this.rawFileDimension,
    });

    factory ProductImagesList.fromJson(Map<String, dynamic> json) => ProductImagesList(
        mediaId: json["media_id"],
        url: json["url"],
        ext: json["ext"],
        fileName: json["file_name"],
        fileSize: json["file_size"],
        rawFileSize: json["raw_file_size"],
        rawFileDimension: json["raw_file_dimension"],
    );

    Map<String, dynamic> toJson() => {
        "media_id": mediaId,
        "url": url,
        "ext": ext,
        "file_name": fileName,
        "file_size": fileSize,
        "raw_file_size": rawFileSize,
        "raw_file_dimension": rawFileDimension,
    };
}
