// ignore_for_file: unused_import, file_names, curly_braces_in_flow_control_structures, avoid_print

import 'package:event_management/class/crud.dart';
import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/widgets/dialogWarning.dart';
import 'package:event_management/services/authData/forgotPass/newPasswordService.dart';
import 'package:event_management/view/auth/forgotpassword/verifyEmail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class NewPasswordController extends GetxController {
  resetPassword();
  goToSuccessScreen();
}

class NewPasswordControllerImpl extends NewPasswordController {
  late TextEditingController password;
  late TextEditingController rePassword;

  GlobalKey<FormState> formState = GlobalKey<FormState>();
  NewPasswordData newPasswordData = NewPasswordData(Get.put(Crud()));
  StatusRequest? statusRequest;

  String? verifyCode;

  bool isshowPassword=true;
  showPassword(){
    isshowPassword=isshowPassword==true ?false : true;
    update();
  }


  @override
  resetPassword() async {
    if (password.text != rePassword.text)
      return 
      showCustomDialogWarning('password not match');
      // Get.defaultDialog(
      //     title: 'warning', middleText: 'password not match');

    var formdata = formState.currentState;
    if (formdata!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await newPasswordData.postdata(
          verifyCode!, password.text, rePassword.text);
      print(
          "===========$verifyCode=====$password=====$rePassword========== Controller $response ");
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        if (response['status_code'] == 200) {
          // data.addAll(response['data']);
          Get.offNamed(
            AppRoutes.onboardingScreen,
          );
        } else {
          showCustomDialogWarning( response['error']);
          //Get.defaultDialog(title: "ُWarning", middleText: response['message']);
          statusRequest = StatusRequest.failure;
        }
      }
      update();
    }
    
  }

  @override
  goToSuccessScreen() {
    var formdata = formState.currentState!;
    if (formdata.validate()) {
      print(' valid');
    } else {
      print('not valid');
    }
    
  }

  @override
  void onInit() {
    verifyCode = Get.arguments['verifyCode'];
    password = TextEditingController();
    rePassword = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    password.dispose();
    rePassword.dispose();
    super.dispose();
  }
}
