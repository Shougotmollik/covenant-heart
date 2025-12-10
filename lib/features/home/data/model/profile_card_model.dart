// To parse this JSON data, do
//
//     final profileCardModel = profileCardModelFromJson(jsonString);

import 'dart:convert';

List<ProfileCardModel> profileCardModelFromJson(String str) => List<ProfileCardModel>.from(json.decode(str).map((x) => ProfileCardModel.fromJson(x)));

String profileCardModelToJson(List<ProfileCardModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ProfileCardModel {
  int id;
  int userId;
  String fullName;
  bool ? isVerified;
  String bio;
  List<String> hobbies;
  String gender;
  int age;
  String country;
  String location;
  String placeId;
  double latitude;
  double longitude;
  int ageFrom;
  int ageTo;
  String smokingChoice;
  String drinkingChoice;
  String faithLevel;
  String faithAndChurch;
  String relationalIntention;
  String fashionStyle;
  String physicalActivity;
  String kids;
  String ethnitity;
  String educationLevel;
  int feet;
  int inch;
  String photo;
  List<ImageModel> images;
  bool showAge;
  bool showLocation;
  bool dateReadyMode;

  ProfileCardModel({
    required this.id,
    required this.userId,
    required this.fullName,
    required this.bio,
    required this.hobbies,
    required this.gender,
    required this.age,
    required this.country,
    required this.location,
    required this.placeId,
    required this.latitude,
    required this.longitude,
    required this.ageFrom,
    required this.ageTo,
    required this.smokingChoice,
    required this.drinkingChoice,
    required this.faithLevel,
    required this.faithAndChurch,
    required this.relationalIntention,
    required this.fashionStyle,
    required this.physicalActivity,
    required this.kids,
    required this.ethnitity,
    required this.educationLevel,
    required this.feet,
    required this.inch,
    required this.photo,
    required this.images,
    required this.dateReadyMode,
    required this.showAge,
    required this.showLocation,
    this.isVerified,
  });

  factory ProfileCardModel.fromJson(Map<String, dynamic> json) => ProfileCardModel(
    id: json["id"],
    userId: json["user_id"],
    fullName: json["full_name"],
    bio: json["bio"],
    hobbies: List<String>.from(json["hobbies"].map((x) => x)),
    gender: json["gender"],
    age: json["age"],
    country: json["country"],
    location: json["location"],
    placeId: json["place_id"],
    latitude: json["latitude"],
    longitude: json["longitude"],
    ageFrom: json["age_from"],
    ageTo: json["age_to"],
    smokingChoice: json["smoking_choice"],
    drinkingChoice: json["drinking_choice"],
    faithLevel: json["faith_level"],
    faithAndChurch: json["faith_and_church"],
    relationalIntention: json["relational_intention"],
    fashionStyle: json["fashion_style"],
    physicalActivity: json["physical_activity"],
    kids: json["kids"],
    ethnitity: json["ethnitity"],
    educationLevel: json["education_level"],
    feet: json["feet"],
    inch: json["inch"],
    photo: json["photo"],
    images: List<ImageModel>.from(json["images"].map((x) => ImageModel.fromJson(x))),
    showAge: json["show_age"],
    showLocation: json["show_location"],
    dateReadyMode: json["date_ready_mode"],
    isVerified: json["is_verified"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user_id": userId,
    "full_name": fullName,
    "bio": bio,
    "hobbies": List<dynamic>.from(hobbies.map((x) => x)),
    "gender": gender,
    "age": age,
    "country": country,
    "location": location,
    "place_id": placeId,
    "latitude": latitude,
    "longitude": longitude,
    "age_from": ageFrom,
    "age_to": ageTo,
    "smoking_choice": smokingChoice,
    "drinking_choice": drinkingChoice,
    "faith_level": faithLevel,
    "faith_and_church": faithAndChurch,
    "relational_intention": relationalIntention,
    "fashion_style": fashionStyle,
    "physical_activity": physicalActivity,
    "kids": kids,
    "ethnitity": ethnitity,
    "education_level": educationLevel,
    "feet": feet,
    "inch": inch,
    "photo": photo,
    "images": List<dynamic>.from(images.map((x) => x.toJson())),
    "date_ready_mode": dateReadyMode,
    "show_age": showAge,
    "show_location": showLocation,
    "is_verified": isVerified,
  };
}

class ImageModel {
  String url;

  ImageModel({
    required this.url,
  });

  factory ImageModel.fromJson(Map<String, dynamic> json) => ImageModel(
    url: json["url"],
  );

  Map<String, dynamic> toJson() => {
    "url": url,
  };
}
