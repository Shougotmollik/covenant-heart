// To parse this JSON data, do
//
//     final notificationModel = notificationModelFromJson(jsonString);

import 'dart:convert';

List<NotificationModel> notificationModelFromJson(String str) => List<NotificationModel>.from(json.decode(str).map((x) => NotificationModel.fromJson(x)));

String notificationModelToJson(List<NotificationModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class NotificationModel {
  int id;
  int user;
  int? match;
  int? prayer;
  String notificationType;
  String text;

  NotificationModel({
    required this.id,
    required this.user,
    required this.match,
    required this.prayer,
    required this.notificationType,
    required this.text,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) => NotificationModel(
    id: json["id"],
    user: json["user"],
    match: json["match"],
    prayer: json["prayer"],
    notificationType: json["notification_type"],
    text: json["text"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user": user,
    "match": match,
    "prayer": prayer,
    "notification_type": notificationType,
    "text": text,
  };
}
