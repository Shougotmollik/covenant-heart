import 'dart:convert';

MessageModel messageModelFromJson(String str) => MessageModel.fromJson(json.decode(str));

String messageModelToJson(MessageModel data) => json.encode(data.toJson());



class MessageModel {
  int id;
  String inboxId;
  List<Message> messages;

  MessageModel({
    required this.id,
    required this.inboxId,
    required this.messages,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) => MessageModel(
    id: json["id"],
    inboxId: json["inbox_id"],
    messages: List<Message>.from(json["messages"].map((x) => Message.fromJson(x))),
  );


  Map<String, dynamic> toJson() => {
    "id": id,
    "inbox_id": inboxId,
    "messages": List<dynamic>.from(messages.map((x) => x.toJson())),
  };
}

class Message {
  int id;
  Profile sender;
  Profile receiver;
  String text;
  bool seen;
  bool deleted;
  String messageType;
  DateTime timestamp;

  Message({
    required this.id,
    required this.sender,
    required this.receiver,
    required this.text,
    required this.seen,
    required this.deleted,
    required this.timestamp,
    required this.messageType,
  });

  factory Message.fromJson(Map<String, dynamic> json) => Message(
    id: json["id"],
    sender: Profile.fromJson(json["sender"]),
    receiver: Profile.fromJson(json["receiver"]),
    text: json["text"],
    seen: json["seen"],
    deleted: json["deleted"],
    timestamp: DateTime.parse(json["timestamp"]).toLocal(),
    messageType: json["message_type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "sender": sender.toJson(),
    "receiver": receiver.toJson(),
    "text": text,
    "seen": seen,
    "deleted": deleted,
    "timestamp": timestamp.toIso8601String(),
    "message_type": messageType,
  };
}

class Profile {
  int id;
  String fullName;
  String photo;

  Profile({
    required this.id,
    required this.fullName,
    required this.photo,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    id: json["id"],
    fullName: json["full_name"],
    photo: json["photo"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "full_name": fullName,
    "photo": photo,
  };
}