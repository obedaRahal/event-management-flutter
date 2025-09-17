// import 'package:ecommerce_manegmeant_system/core/class/statuse_request.dart';
// import 'package:ecommerce_manegmeant_system/core/constatn/app_routes.dart';
//import 'package:ecommerce_manegmeant_system/data/data_source/remot/auth/register_data.dart';
// ignore_for_file: avoid_print, unused_import

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/services/authData/register_data.dart';
import 'package:event_management/view/auth/verifyregister.dart';
import 'package:event_management/widgets/dialogWarning.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class RegisterController extends GetxController {
  signup();
}

class RegisterControllerImp extends RegisterController {
  GlobalKey<FormState> formState = GlobalKey<FormState>();

  SignupData signupData = SignupData(Get.find());
  late TextEditingController username;
  late TextEditingController email;
  late TextEditingController confirmPassword;
  late TextEditingController password;
  StatusRequest? statusRequest;

  @override
  signup() async {
    if (formState.currentState!.validate()) {
      print(5555555);
      statusRequest = StatusRequest.loading;
      print(statusRequest);
      update();
      var response = await signupData.postData(
          username.text, email.text, password.text, confirmPassword.text);
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        //print(response.body);
        if (response["status_code"] == 200 || response["status_code"] == 201) {
          print('im in register cont ${response["status_code"]}');
          
          Get.bottomSheet(VerifyRegister() , );

          Get.delete<RegisterControllerImp>();
        } else {
          print("im in else in register contttt");
          //print(response.body);
          showCustomDialogWarning(response['error']);
          statusRequest == StatusRequest.failure;
        }
      }
      update();
    }
  }

  @override
  void onInit() {
    username = TextEditingController();
    email = TextEditingController();
    confirmPassword = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    username.dispose();
    email.dispose();
    confirmPassword.dispose();
    password.dispose();
    super.dispose();
  }
}
