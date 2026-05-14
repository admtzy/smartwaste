import 'dart:convert';

import 'package:http/http.dart'
as http;

import '../config/api_config.dart';
import '../models/login_model.dart';

class AuthService {

  static Future<String?> login(
      LoginModel loginModel) async {

    final response = await http.post(

      Uri.parse(
        "${ApiConfig.baseUrl}/api/auth/login",
      ),

      headers: {

        "Content-Type":
        "application/json",

        "Accept":
        "application/json",

      },

      body: jsonEncode(
        loginModel.toJson(),
      ),
    );

    if (response.statusCode == 200) {

      final data =
      jsonDecode(response.body);

      return data['data']['token'];
    }

    return null;
  }
}