import 'dart:convert';


String signUpDtoToJson(SignUpDto data) => json.encode(data.toJson());

class SignUpDto {
  String fullName;
  String emailAddress;
  String password;
  String confirmPassword;

  SignUpDto({
    required this.fullName,
    required this.emailAddress,
    required this.password,
    required this.confirmPassword,
  });

  Map<String, dynamic> toJson() => {
    "full_name": fullName,
    "email_address": emailAddress,
    "password": password,
    "confirm_password": confirmPassword,
  };
}
