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
  String photo;
  bool isActive;
  bool isSubscribed;
  bool isVerified;
  String role;
  Profile profile;
  List<Image> images;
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
    required this.profile,
    required this.images,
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
    profile: Profile.fromJson(json["profile"]),
    images: List<Image>.from(json["images"].map((x) => Image.fromJson(x))),
    scripture: json["scripture"] ,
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
    "profile": profile.toJson(),
    "images": List<dynamic>.from(images.map((x) => x.toJson())),
    "scripture": scripture,
  };
}

class Image {
  int id;
  int user;
  String image;

  Image({
    required this.id,
    required this.user,
    required this.image,
  });

  factory Image.fromJson(Map<String, dynamic> json) => Image(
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
  double height;

  Profile({
    required this.id,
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
    required this.height,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    id: json["id"],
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
    height: json["height"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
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
    "height": height,
  };
}
