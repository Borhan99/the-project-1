import 'package:dio/dio.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:the_project/features/login/domain/models/entities/login_model.dart';

class AuthService {
  final Dio dio;
  AuthService({required this.dio});
  String baseUrl = "https://doctor-booking-app-backend-6f8j.onrender.com";
  late Response response;

  Future<bool> login({required LoginModel loginInfo}) async {
    String login = "login";
    try {
      response = await dio.post("$baseUrl/$login", data: loginInfo.toMap());
      if (response.statusCode == 200) {
        print(response.data);
        // ! user Hive Package for Store Large Data and Models
        final prefs = await SharedPreferences.getInstance();
        prefs.setString('token', response.data['token']);
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print(e);
      return false;
    }
  }

  Future<LoginModel?> getProfile() async {
    String userProfile = "me";
    try {
      final prefs = await SharedPreferences.getInstance();
      response = await dio.get(
        "$baseUrl/$userProfile",
        options: Options(
          headers: {"Authorization": "Bearer ${prefs.getString('token')}"},
        ),
      );
      if (response.statusCode == 200) {
        LoginModel user = LoginModel.fromMap(response.data);
        return user;
      } else {
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }
}
