import 'dart:convert';

import 'package:day7/data/api/api_client.dart';
import 'package:day7/data/models/user_models.dart';
import 'package:day7/screens/home_screen.dart';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServises {
  ApiClient _apiClient = ApiClient();

  Future<UserModel?> login(
    String username,
    String Password,
  ) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    try {
      dio.Response loginresponse = await _apiClient.postData(
        '/auth/login',
        body: {"username": username, "password": Password},
      );

      if (loginresponse.statusCode == 200 && loginresponse.data != null) {
        UserModel userdata = UserModel.fromJson(loginresponse.data);
        prefs.setBool("isLogin", true);
        prefs.setString("userData", jsonEncode(userdata.toJson()));
        // Navigator.pushReplacement(
        //   context,
        //   MaterialPageRoute(builder: (context) => const HomeScreen()),
        // );
        Get.snackbar("ok", "login ok");
        Get.off(HomeScreen());
        return userdata;
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return null;
    }
  }
}
