import 'dart:convert';

AdvertisementModel advertisementModelFromJson(String str) => AdvertisementModel.fromJson(json.decode(str));

String advertisementModelToJson(AdvertisementModel data) => json.encode(data.toJson());

class AdvertisementModel {
  int id;
  String title;
  String company;
  String link;
  String banner;
  String note;
  DateTime startDate;
  DateTime endDate;
  bool isActive;

  AdvertisementModel({
    required this.id,
    required this.title,
    required this.company,
    required this.link,
    required this.banner,
    required this.note,
    required this.startDate,
    required this.endDate,
    required this.isActive,
  });

  factory AdvertisementModel.fromJson(Map<String, dynamic> json) => AdvertisementModel(
    id: json["id"],
    title: json["title"],
    company: json["company"],
    link: json["link"],
    banner: json["banner"],
    note: json["note"],
    startDate: DateTime.parse(json["start_date"]),
    endDate: DateTime.parse(json["end_date"]),
    isActive: json["is_active"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "company": company,
    "link": link,
    "banner": banner,
    "note": note,
    "start_date": "${startDate.year.toString().padLeft(4, '0')}-${startDate.month.toString().padLeft(2, '0')}-${startDate.day.toString().padLeft(2, '0')}",
    "end_date": "${endDate.year.toString().padLeft(4, '0')}-${endDate.month.toString().padLeft(2, '0')}-${endDate.day.toString().padLeft(2, '0')}",
    "is_active": isActive,
  };
}
