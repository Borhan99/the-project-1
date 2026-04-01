import 'dart:convert';

LoginModel loginFromMap(String str) => LoginModel.fromMap(json.decode(str));

String loginToMap(LoginModel data) => json.encode(data.toMap());

class LoginModel {
  final String email;
  final String password;

  LoginModel({required this.email, required this.password});

  factory LoginModel.fromMap(Map<String, dynamic> json) =>
      LoginModel(email: json["email"], password: json["password"]);

  Map<String, dynamic> toMap() => {"email": email, "password": password};
}
