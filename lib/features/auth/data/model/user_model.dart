// To parse this JSON data, do
//
//     final userModel = userModelFromJson(jsonString);

import 'dart:convert';

UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));

String userModelToJson(UserModel data) => json.encode(data.toJson());

class UserModel {
  int userId;
  String fullName;
  String emailAddress;
  String? photo;
  bool isActive;
  bool isSubscribed;
  bool isVerified;
  String role;
  DateTime createdAt;
  Profile profile;
  List<ImageModel> images;
  bool notificationOnNewMatch;
  bool notificationOnNewMessage;
  bool notificationOnNewPrayer;
  bool showAge;
  bool showLocation;
  bool showOnlineStatus;
  bool dateReadyMode;
  String scripture;

  UserModel({
    required this.userId,
    required this.fullName,
    required this.emailAddress,
    required this.photo,
    required this.isActive,
    required this.isSubscribed,
    required this.isVerified,
    required this.role,
    required this.createdAt,
    required this.profile,
    required this.images,
    required this.notificationOnNewMatch,
    required this.notificationOnNewMessage,
    required this.notificationOnNewPrayer,
    required this.showAge,
    required this.showLocation,
    required this.showOnlineStatus,
    required this.dateReadyMode,
    required this.scripture,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    userId: json["user_id"],
    fullName: json["full_name"],
    emailAddress: json["email_address"],
    photo: json["photo"],
    isActive: json["is_active"],
    isSubscribed: json["is_subscribed"],
    isVerified: json["is_verified"],
    role: json["role"],
    createdAt: DateTime.parse(json["created_at"]),
    profile: Profile.fromJson(json["profile"]),
    images: List<ImageModel>.from(json["images"].map((x) => ImageModel.fromJson(x))),
    notificationOnNewMatch: json["notification_on_new_match"],
    notificationOnNewMessage: json["notification_on_new_message"],
    notificationOnNewPrayer: json["notification_on_new_prayer"],
    showAge: json["show_age"],
    showLocation: json["show_location"],
    showOnlineStatus: json["show_online_status"],
    dateReadyMode: json["date_ready_mode"],
    scripture: json["scripture"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "full_name": fullName,
    "email_address": emailAddress,
    "photo": photo,
    "is_active": isActive,
    "is_subscribed": isSubscribed,
    "is_verified": isVerified,
    "role": role,
    "created_at": createdAt.toIso8601String(),
    "profile": profile.toJson(),
    "images": List<dynamic>.from(images.map((x) => x.toJson())),
    "notification_on_new_match": notificationOnNewMatch,
    "notification_on_new_message": notificationOnNewMessage,
    "notification_on_new_prayer": notificationOnNewPrayer,
    "show_age": showAge,
    "show_location": showLocation,
    "show_online_status": showOnlineStatus,
    "date_ready_mode": dateReadyMode,
    "scripture": scripture,
  };
}

class ImageModel {
  int id;
  int user;
  String image;

  ImageModel({
    required this.id,
    required this.user,
    required this.image,
  });

  factory ImageModel.fromJson(Map<String, dynamic> json) => ImageModel(
    id: json["id"],
    user: json["user"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "user": user,
    "image": image,
  };
}

class Profile {
  int id;
  DateTime createdAt;
  DateTime updatedAt;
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
  String futureKids;

  Profile({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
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
    required this.futureKids,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    id: json["id"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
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
    futureKids: json["future_kids"]??"Want more kids",
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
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
    "future_kids": futureKids,
  };
}
