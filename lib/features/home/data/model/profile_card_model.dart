// To parse this JSON data, do
//
//     final profileCardModel = profileCardModelFromJson(jsonString);

import 'dart:convert';

List<ProfileCardModel> profileCardModelFromJson(String str) => List<ProfileCardModel>.from(json.decode(str).map((x) => ProfileCardModel.fromJson(x)));

String profileCardModelToJson(List<ProfileCardModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ProfileCardModel {
  int userId;
  String fullName;
  String bio;
  List<String> hobbies;
  String gender;
  int age;
  String country;
  String location;
  int ageFrom;
  int ageTo;
  String smokingChoice;
  String drinkingChoice;
  String faithLevel;
  String faithAndChurch;
  String relationalIntention;
  String fashionStyle;
  String physicalActivity;
  String photo;
  List<Image> images;
  bool dateReadyMode;

  ProfileCardModel({
    required this.userId,
    required this.fullName,
    required this.bio,
    required this.hobbies,
    required this.gender,
    required this.age,
    required this.country,
    required this.location,
    required this.ageFrom,
    required this.ageTo,
    required this.smokingChoice,
    required this.drinkingChoice,
    required this.faithLevel,
    required this.faithAndChurch,
    required this.relationalIntention,
    required this.fashionStyle,
    required this.physicalActivity,
    required this.photo,
    required this.images,
    required this.dateReadyMode,
  });

  factory ProfileCardModel.fromJson(Map<String, dynamic> json) => ProfileCardModel(
    userId: json["user_id"],
    fullName: json["full_name"],
    bio: json["bio"],
    hobbies: List<String>.from(json["hobbies"].map((x) => x)),
    gender: json["gender"],
    age: json["age"],
    country: json["country"],
    location: json["location"],
    ageFrom: json["age_from"],
    ageTo: json["age_to"],
    smokingChoice: json["smoking_choice"],
    drinkingChoice: json["drinking_choice"],
    faithLevel: json["faith_level"],
    faithAndChurch: json["faith_and_church"],
    relationalIntention: json["relational_intention"],
    fashionStyle: json["fashion_style"],
    physicalActivity: json["physical_activity"],
    photo: json["photo"],
    images: List<Image>.from(json["images"].map((x) => Image.fromJson(x))),
    dateReadyMode: json["date_ready_mode"]??false,
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "full_name": fullName,
    "bio": bio,
    "hobbies": List<dynamic>.from(hobbies.map((x) => x)),
    "gender": gender,
    "age": age,
    "country": country,
    "location": location,
    "age_from": ageFrom,
    "age_to": ageTo,
    "smoking_choice": smokingChoice,
    "drinking_choice": drinkingChoice,
    "faith_level": faithLevel,
    "faith_and_church": faithAndChurch,
    "relational_intention": relationalIntention,
    "fashion_style": fashionStyle,
    "physical_activity": physicalActivity,
    "photo": photo,
    "images": List<dynamic>.from(images.map((x) => x.toJson())),
    "date_ready_mode": dateReadyMode,
  };
}

class Image {
  String url;

  Image({
    required this.url,
  });

  factory Image.fromJson(Map<String, dynamic> json) => Image(
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "url": url,
  };
}
