// ignore_for_file: unused_import, file_names, avoid_print

import 'package:event_management/class/crud.dart';
import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/widgets/dialogWarning.dart';
import 'package:event_management/services/authData/forgotPass/verifyEmailService.dart';
import 'package:event_management/view/auth/forgotpassword/newPassword_screen.dart';
import 'package:event_management/view/auth/forgotpassword/verifyEmail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class VerifyEmailController extends GetxController {
  checkCode();
  goToNewPasswordScreen(String verifyCode);
}

class VerifyEmailControllerImpl extends VerifyEmailController {
  //late TextEditingController verifyCode;
  //String? email;
  VerifyCodeEmailData verifyCodeEmailData =
      VerifyCodeEmailData(Get.put(Crud()));

  StatusRequest? statusRequest;

  @override
  checkCode() {}

  @override
  goToNewPasswordScreen(verifyCode) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await verifyCodeEmailData.postdata(
      verifyCode,
    );
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status_code'] == 200) {
        // data.addAll(response['data']);
        Get.to(NewPasswordScreenScreen(),
            arguments: {"verifyCode": verifyCode});
      } else {
        //Get.defaultDialog(title: "ُWarning", middleText: "The selected code is invalid.");
        statusRequest = StatusRequest.failure;
        showCustomDialogWarning(' The selected code is invalid.');
      }
    }
    update();
  }

  @override
  void onInit() {
    //verifyCode = TextEditingController();
    //email = Get.arguments['email'];

    super.onInit();
  }

  @override
  void dispose() {
    //verifyCode.dispose();

    super.dispose();
  }
}
