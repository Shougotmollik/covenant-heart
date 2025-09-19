// To parse this JSON data, do
//
//     final loginResponse = loginResponseFromJson(jsonString);

import 'dart:convert';

LoginResponse loginResponseFromJson(String str) => LoginResponse.fromJson(json.decode(str));

String loginResponseToJson(LoginResponse data) => json.encode(data.toJson());

class LoginResponse {
  String accessToken;
  String refreshToken;
  int accessTokenValidTill;
  int userId;
  String role;
  bool isVerified;
  bool profileIsComplete;

  LoginResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.accessTokenValidTill,
    required this.userId,
    required this.role,
    required this.isVerified,
    required this.profileIsComplete,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) => LoginResponse(
    accessToken: json["access_token"],
    refreshToken: json["refresh_token"],
    accessTokenValidTill: json["access_token_valid_till"],
    userId: json["user_id"],
    role: json["role"],
    isVerified: json["is_verified"],
    profileIsComplete: json["profile_is_complete"],
  );

  Map<String, dynamic> toJson() => {
    "access_token": accessToken,
    "refresh_token": refreshToken,
    "access_token_valid_till": accessTokenValidTill,
    "user_id": userId,
    "role": role,
    "is_verified": isVerified,
    "profile_is_complete": profileIsComplete,
  };
}
