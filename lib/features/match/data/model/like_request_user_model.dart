// To parse this JSON data, do
//
//     final likeRequestUser = likeRequestUserFromJson(jsonString);

import 'dart:convert';

List<LikeRequestUser> likeRequestUserFromJson(String str) => List<LikeRequestUser>.from(json.decode(str).map((x) => LikeRequestUser.fromJson(x)));

String likeRequestUserToJson(List<LikeRequestUser> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class LikeRequestUser {
  int id;
  Receiver sender;
  Receiver receiver;
  bool isAMatch;
  List<String> mutualInterests;

  LikeRequestUser({
    required this.id,
    required this.sender,
    required this.receiver,
    required this.isAMatch,
    required this.mutualInterests,
  });

  factory LikeRequestUser.fromJson(Map<String, dynamic> json) => LikeRequestUser(
    id: json["id"],
    sender: Receiver.fromJson(json["sender"]),
    receiver: Receiver.fromJson(json["receiver"]),
    isAMatch: json["is_a_match"],
    mutualInterests: List<String>.from(json["mutual_interests"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "sender": sender.toJson(),
    "receiver": receiver.toJson(),
    "is_a_match": isAMatch,
    "mutual_interests": List<dynamic>.from(mutualInterests.map((x) => x)),
  };
}

class Receiver {
  int id;
  String fullName;
  int age;
  String photo;
  String faithAndChurch;
  String country;
  String location;
  List<String> hobbies;

  Receiver({
    required this.id,
    required this.fullName,
    required this.age,
    required this.photo,
    required this.faithAndChurch,
    required this.country,
    required this.location,
    required this.hobbies,
  });

  factory Receiver.fromJson(Map<String, dynamic> json) => Receiver(
    id: json["id"],
    fullName: json["full_name"],
    age: json["age"],
    photo: json["photo"],
    faithAndChurch: json["faith_and_church"],
    country: json["country"],
    location: json["location"],
    hobbies: List<String>.from(json["hobbies"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "full_name": fullName,
    "age": age,
    "photo": photo,
    "faith_and_church": faithAndChurch,
    "country": country,
    "location": location,
    "hobbies": List<dynamic>.from(hobbies.map((x) => x)),
  };
}
