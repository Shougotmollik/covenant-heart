// To parse this JSON data, do
//
//     final myPrayerModel = myPrayerModelFromJson(jsonString);

import 'dart:convert';

List<MyPrayerModel> myPrayerModelFromJson(String str) => List<MyPrayerModel>.from(json.decode(str).map((x) => MyPrayerModel.fromJson(x)));

String myPrayerModelToJson(List<MyPrayerModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class MyPrayerModel {
  int id;
  int user;
  String text;
  int prayersCount;
  DateTime createdAt;
  String fullName;
  String photo;
  String country;
  String location;
  bool isPrayed;

  MyPrayerModel({
    required this.id,
    required this.user,
    required this.text,
    required this.prayersCount,
    required this.createdAt,
    required this.fullName,
    required this.photo,
    required this.country,
    required this.location,
    required this.isPrayed,
  });

  factory MyPrayerModel.fromJson(Map<String, dynamic> json) => MyPrayerModel(
    id: json["id"],
    user: json["user"],
    text: json["text"],
    prayersCount: json["prayers_count"],
    createdAt: DateTime.parse(json["created_at"]).toLocal(),
    fullName: json["full_name"],
    photo: json["photo"],
    country: json["country"],
    location: json["location"],
    isPrayed: json["is_prayed"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user": user,
    "text": text,
    "prayers_count": prayersCount,
    "created_at": createdAt.toIso8601String(),
    "full_name": fullName,
    "photo": photo,
    "country": country,
    "location": location,
    "is_prayed": isPrayed,
  };
}
