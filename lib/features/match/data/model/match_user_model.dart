// To parse this JSON data, do
//
//     final matchUser = matchUserFromJson(jsonString);

import 'dart:convert';

List<MatchUser> matchUserFromJson(String str) => List<MatchUser>.from(json.decode(str).map((x) => MatchUser.fromJson(x)));

String matchUserToJson(List<MatchUser> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class MatchUser {
  int id;
  String connectionId;
  Profile sender;
  Profile receiver;
  bool blocked;
  bool unfriended;
  String inboxId;
  List<String> mutualInterests;

  MatchUser({
    required this.id,
    required this.connectionId,
    required this.sender,
    required this.receiver,
    required this.blocked,
    required this.unfriended,
    required this.inboxId,
    required this.mutualInterests,
  });

  factory MatchUser.fromJson(Map<String, dynamic> json) => MatchUser(
    id: json["id"],
    connectionId: json["connection_id"],
    sender: Profile.fromJson(json["sender"]),
    receiver: Profile.fromJson(json["receiver"]),
    blocked: json["blocked"],
    unfriended: json["unfriended"],
    inboxId: json["inbox_id"],
    mutualInterests: List<String>.from(json["mutual_interests"].map((x) => x)),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "connection_id": connectionId,
    "sender": sender.toJson(),
    "receiver": receiver.toJson(),
    "blocked": blocked,
    "unfriended": unfriended,
    "inbox_id": inboxId,
    "mutual_interests": List<dynamic>.from(mutualInterests.map((x) => x)),
  };
}

class Profile {
  int id;
  String fullName;
  int age;
  String photo;
  String faithAndChurch;
  String country;
  String location;
  List<String> hobbies;
  String gender;
  bool isOnline;
  bool showOnlineStatus;

  Profile({
    required this.id,
    required this.fullName,
    required this.age,
    required this.photo,
    required this.faithAndChurch,
    required this.country,
    required this.location,
    required this.hobbies,
    required this.gender,
    required this.isOnline,
    required this.showOnlineStatus,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    id: json["id"],
    fullName: json["full_name"],
    age: json["age"],
    photo: json["photo"],
    faithAndChurch: json["faith_and_church"],
    country: json["country"],
    location: json["location"],
    gender:  json["gender"],
    isOnline: json["is_online"] ,
    showOnlineStatus: json["show_online_status"] ,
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
    "gender":gender,
    "is_online": isOnline,
    "show_online_status": showOnlineStatus,
    "hobbies": List<dynamic>.from(hobbies.map((x) => x)),
  };
}
