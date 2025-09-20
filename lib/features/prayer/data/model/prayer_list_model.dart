import 'dart:convert';



List<PrayerListModel> prayerListModelFromJson(String str) => List<PrayerListModel>.from(json.decode(str).map((x) => PrayerListModel.fromJson(x)));
String prayerListModelToJson(List<PrayerListModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));



class PrayerListModel {
  int id;
  int request;
  SentBy sentBy;
  DateTime createdAt;

  PrayerListModel({
    required this.id,
    required this.request,
    required this.sentBy,
    required this.createdAt,
  });

  factory PrayerListModel.fromJson(Map<String, dynamic> json) => PrayerListModel(
    id: json["id"],
    request: json["request"],
    sentBy: SentBy.fromJson(json["sent_by"]),
    createdAt: DateTime.parse(json["created_at"]).toLocal(),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "request": request,
    "sent_by": sentBy.toJson(),
    "created_at": createdAt.toIso8601String(),
  };
}

class SentBy {
  String fullName;
  String photo;

  SentBy({
    required this.fullName,
    required this.photo,
  });

  factory SentBy.fromJson(Map<String, dynamic> json) => SentBy(
    fullName: json["full_name"],
    photo: json["photo"],
  );

  Map<String, dynamic> toJson() => {
    "full_name": fullName,
    "photo": photo,
  };
}
