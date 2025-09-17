// import 'package:ecommerce_manegmeant_system/core/class/dialog_worrning.dart';
// import 'package:ecommerce_manegmeant_system/core/class/statuse_request.dart';
//import 'package:ecommerce_manegmeant_system/core/constatn/app_routes.dart';
// ignore_for_file: must_call_super, avoid_print

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/helper/TOKEN.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/services/authData/login.dart';
import 'package:event_management/widgets/dialogWarning.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class LoginController extends GetxController {
  gotoRegister();
  login1();
  gotoForgetPassword();
}

class LoginControllerImp extends LoginController {
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  LoginData loginData = LoginData(Get.find());
  late TextEditingController email;
  late TextEditingController password;
  StatusRequest? statusRequest;
  @override
  login1() async {
    if (formState.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await loginData.postData(email.text, password.text);
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response["status_code"] == 200) {
          await saveToken(response["token"]);
          print('im in log in in 200 and token is ${response["token"]}');
          // data.addAll(response["data"]);
          Get.offNamed(AppRoutes.NavBar);
        } else {
          showCustomDialogWarning(response['error']);
          statusRequest == StatusRequest.failure;
        }
      }
      update();
    }
    Get.delete<LoginControllerImp>();
  }

  @override
  gotoRegister() {
    Get.toNamed(AppRoutes.register);
  }

  @override
  void onInit() {
    email = TextEditingController();
    password = TextEditingController();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  gotoForgetPassword() {
    Get.toNamed(AppRoutes.forgetPassword);
  }
}
