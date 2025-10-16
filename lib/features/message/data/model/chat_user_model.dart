import 'dart:convert';

List<InboxModel> inboxModelFromJson(String str) => List<InboxModel>.from(json.decode(str).map((x) => InboxModel.fromJson(x)));
String inboxModelToJson(List<InboxModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class InboxModel {
  final int id;
  final String inboxId;
  final int match;
  final ChatUser chatUser;
  final bool blocked;
   LastMessage? lastMessage;
   int unseenCount;


  InboxModel({
    required this.id,
    required this.inboxId,
    required this.match,
    required this.chatUser,
    required this.blocked,
    this.lastMessage,
    required this.unseenCount,

  });

  factory InboxModel.fromJson(Map<String, dynamic> json) => InboxModel(
    id: json["id"],
    inboxId: json["inbox_id"],
    match: json["match"],
    chatUser: ChatUser.fromJson(json["chat_user"]),
    blocked: json["blocked"],
    lastMessage: json["last_message"] != null
        ? LastMessage.fromJson(json["last_message"])
        : null,
    unseenCount: json["unseen_count"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "inbox_id": inboxId,
    "match": match,
    "chat_user": chatUser.toJson(),
    "blocked": blocked,
    "last_message": lastMessage?.toJson(),
    "unseen_count": unseenCount,
  };
}

class ChatUser {
  final int id;
  final String name;
  final String photo;
  final bool isOnline;
  final bool showOnlineStatus;

  ChatUser({
    required this.name,
    required this.photo,
    required this.id,
    required this.isOnline,
    required this.showOnlineStatus ,
  });

  factory ChatUser.fromJson(Map<String, dynamic> json) => ChatUser(
    name: json["name"],
    photo: json["photo"],
    isOnline: json["is_online"] ?? false,
    id: json["id"],
    showOnlineStatus: json["show_online_status"] ,
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "photo": photo,
    "is_online": isOnline,
    "id": id,
    "show_online_status": showOnlineStatus ,
  };
}

class LastMessage {
  final String sender;
  final String receiver;
   String message;
  final bool seen;
   DateTime timestamp;

  LastMessage({
    required this.sender,
    required this.receiver,
    required this.message,
    required this.seen,
    required this.timestamp,
  });

  factory LastMessage.fromJson(Map<String, dynamic> json) => LastMessage(
    sender: json["sender"],
    receiver: json["receiver"],
    message: json["message"],
    seen: json["seen"],
    timestamp: DateTime.parse(json["timestamp"]).toLocal(),
  );

  Map<String, dynamic> toJson() => {
    "sender": sender,
    "receiver": receiver,
    "message": message,
    "seen": seen,
    "timestamp": timestamp.toIso8601String(),
  };
}
