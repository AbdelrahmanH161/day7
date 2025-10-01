import 'package:day7/data/models/user_models.dart';
import 'package:day7/data/services/auth_servises.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final usernmaeController = TextEditingController();
  final passwordController = TextEditingController();
  AuthServises authServises = AuthServises();
  UserModel? userModel;
  
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

    void login() async {
    if (formKey.currentState!.validate()) {
      userModel = await authServises.login(
        usernmaeController.text,
        passwordController.text
        
      );
      update();
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    usernmaeController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  void update([List<Object>? ids, bool condition = true]) {
    // TODO: implement update
    super.update(ids, condition);
  }
}
