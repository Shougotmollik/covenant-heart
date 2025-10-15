// To parse this JSON data, do
//
//     final blockListResponse = blockListResponseFromJson(jsonString);

import 'dart:convert';

List<BlockListResponse> blockListResponseFromJson(String str) => List<BlockListResponse>.from(json.decode(str).map((x) => BlockListResponse.fromJson(x)));

String blockListResponseToJson(List<BlockListResponse> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class BlockListResponse {
  int id;
  int match;
  int blockedBy;
  BlockedUser blockedUser;
  DateTime createdAt;
  String inboxId;

  BlockListResponse({
    required this.id,
    required this.match,
    required this.blockedBy,
    required this.blockedUser,
    required this.createdAt,
    required this.inboxId,
  });

  factory BlockListResponse.fromJson(Map<String, dynamic> json) => BlockListResponse(
    id: json["id"],
    match: json["match"],
    blockedBy: json["blocked_by"],
    blockedUser: BlockedUser.fromJson(json["blocked_user"]),
    createdAt: DateTime.parse(json["created_at"]),
    inboxId: json["inbox_id"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "match": match,
    "blocked_by": blockedBy,
    "blocked_user": blockedUser.toJson(),
    "created_at": createdAt.toIso8601String(),
    "inbox_id": inboxId,
  };
}

class BlockedUser {
  String fullName;
  String photo;

  BlockedUser({
    required this.fullName,
    required this.photo,
  });

  factory BlockedUser.fromJson(Map<String, dynamic> json) => BlockedUser(
    fullName: json["full_name"],
    photo: json["photo"],
  );

  Map<String, dynamic> toJson() => {
    "full_name": fullName,
    "photo": photo,
  };
}
