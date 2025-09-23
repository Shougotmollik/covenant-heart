// To parse this JSON data, do
//
//     final settingsModel = settingsModelFromJson(jsonString);

import 'dart:convert';

SettingsModel settingsModelFromJson(String str) => SettingsModel.fromJson(json.decode(str));

String settingsModelToJson(SettingsModel data) => json.encode(data.toJson());

class SettingsModel {
  int id;
  int user;
  bool notificationOnNewMatch;
  bool notificationOnNewMessage;
  bool notificationOnNewPrayer;
  bool showAge;
  bool showLocation;
  bool showOnlineStatus;
  bool dateReadyMode;

  SettingsModel({
    required this.id,
    required this.user,
    required this.notificationOnNewMatch,
    required this.notificationOnNewMessage,
    required this.notificationOnNewPrayer,
    required this.showAge,
    required this.showLocation,
    required this.showOnlineStatus,
    required this.dateReadyMode,
  });

  factory SettingsModel.fromJson(Map<String, dynamic> json) => SettingsModel(
    id: json["id"],
    user: json["user"],
    notificationOnNewMatch: json["notification_on_new_match"],
    notificationOnNewMessage: json["notification_on_new_message"],
    notificationOnNewPrayer: json["notification_on_new_prayer"],
    showAge: json["show_age"],
    showLocation: json["show_location"],
    showOnlineStatus: json["show_online_status"],
    dateReadyMode: json["date_ready_mode"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user": user,
    "notification_on_new_match": notificationOnNewMatch,
    "notification_on_new_message": notificationOnNewMessage,
    "notification_on_new_prayer": notificationOnNewPrayer,
    "show_age": showAge,
    "show_location": showLocation,
    "show_online_status": showOnlineStatus,
    "date_ready_mode": dateReadyMode,
  };
}
