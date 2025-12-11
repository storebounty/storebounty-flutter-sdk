// To parse this JSON data, do
//
//     final auctionModel = auctionModelFromJson(jsonString);

import 'dart:convert';

AuctionModel auctionModelFromJson(String str) => AuctionModel.fromJson(json.decode(str));

String auctionModelToJson(AuctionModel data) => json.encode(data.toJson());

class AuctionModel {
    String status;
    int code;
    String message;
    String timestamp;
    List<AuctionData> data;

    AuctionModel({
        required this.status,
        required this.code,
        required this.message,
        required this.timestamp,
        required this.data,
    });

    factory AuctionModel.fromJson(Map<String, dynamic> json) => AuctionModel(
        status: json["status"],
        code: json["code"],
        message: json["message"],
        timestamp: json["timestamp"],
        data: List<AuctionData>.from(json["data"].map((x) => AuctionData.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "code": code,
        "message": message,
        "timestamp": timestamp,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
    };
}

class AuctionData {
    int id;
    dynamic eventKey;
    String title;
    String description;
    dynamic deposit;
    bool depositRequired;
    String status;
    String scheduledStartAt;
    String scheduledEndAt;
    dynamic startedAt;
    dynamic endedAt;
    dynamic pausedAt;
    dynamic staffId;
    dynamic lots;

    AuctionData({
        required this.id,
        required this.eventKey,
        required this.title,
        required this.description,
        required this.deposit,
        required this.depositRequired,
        required this.status,
        required this.scheduledStartAt,
        required this.scheduledEndAt,
        required this.startedAt,
        required this.endedAt,
        required this.pausedAt,
        required this.staffId,
        required this.lots,
    });

    factory AuctionData.fromJson(Map<String, dynamic> json) => AuctionData(
        id: json["id"],
        eventKey: json["event_key"],
        title: json["title"],
        description: json["description"],
        deposit: json["deposit"],
        depositRequired: json["deposit_required"],
        status: json["status"],
        scheduledStartAt: json["scheduled_start_at"],
        scheduledEndAt: json["scheduled_end_at"],
        startedAt: json["started_at"],
        endedAt: json["ended_at"],
        pausedAt: json["paused_at"],
        staffId: json["staff_id"],
        lots: json["lots"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "event_key": eventKey,
        "title": title,
        "description": description,
        "deposit": deposit,
        "deposit_required": depositRequired,
        "status": status,
        "scheduled_start_at": scheduledStartAt,
        "scheduled_end_at": scheduledEndAt,
        "started_at": startedAt,
        "ended_at": endedAt,
        "paused_at": pausedAt,
        "staff_id": staffId,
        "lots": lots,
    };
}
