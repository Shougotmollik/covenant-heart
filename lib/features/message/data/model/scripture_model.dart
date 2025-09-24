// To parse this JSON data, do
//
//     final scriptureModel = scriptureModelFromJson(jsonString);

import 'dart:convert';

List<ScriptureModel> scriptureModelFromJson(String str) => List<ScriptureModel>.from(json.decode(str).map((x) => ScriptureModel.fromJson(x)));

String scriptureModelToJson(List<ScriptureModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ScriptureModel {
  int id;
  String book;
  int chapter;
  String text;
  int verseNumber;

  ScriptureModel({
    required this.id,
    required this.book,
    required this.chapter,
    required this.text,
    required this.verseNumber,
  });

  factory ScriptureModel.fromJson(Map<String, dynamic> json) => ScriptureModel(
    id: json["id"],
    book: json["book"],
    chapter: json["chapter"],
    text: json["text"],
    verseNumber: json["verse_number"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "book": book,
    "chapter": chapter,
    "text": text,
    "verse_number": verseNumber,
  };
}
