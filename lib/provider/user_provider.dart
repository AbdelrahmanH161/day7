import 'dart:convert';

import 'package:day7/data/models/user_models.dart';
import 'package:day7/data/services/auth_servises.dart';
import 'package:day7/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider with ChangeNotifier {
  final formKey = GlobalKey<FormState>();
  final usernmaeController = TextEditingController();
  final passwordController = TextEditingController();
  AuthServises authServises = AuthServises();
  UserModel? userModel;

  UserProvider() {
    loadData();
  }

  // void login(context) async {
  //   if (formKey.currentState!.validate()) {
  //     userModel = await authServises.login(
  //       usernmaeController.text,
  //       passwordController.text,
  //       context,
  //     );
  //     notifyListeners();
  //   }
  // }

  Future loadData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("userData");
    if (data != null) {
      print(data);
      dynamic da = jsonDecode(data);
      userModel = UserModel.fromJson(da);
      notifyListeners();
    } else {
      userModel = null;
    }
  }

  void updateusername() {
    userModel?.username = "abdo";
    notifyListeners();
  }
}
