// ignore_for_file: unused_import, file_names, avoid_print, non_constant_identifier_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/widgets/dialogWarning.dart';
import 'package:event_management/services/authData/forgotPass/forgotPasswordService.dart';
import 'package:event_management/view/auth/forgotpassword/verifyEmail_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class ForgotPasswordController extends GetxController {
  checkemail();
}

class ForgotPasswordControllerImpl extends ForgotPasswordController {
  late TextEditingController email;

  GlobalKey<FormState> formState = GlobalKey<FormState>();
  StatusRequest? statusRequest;

  ForgotpasswordData forgotpasswordData = ForgotpasswordData(Get.put(Crud()));

  @override
  checkemail() async {
    var formdata = formState.currentState;
    if (formdata!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await forgotpasswordData.postdata(email.text);
      print("=============================== Controller $response and ======$statusRequest ");
      statusRequest = handlingData(response);//here is the errorrrrrrrrrrrrrrrrrrrrrrrrrrrrr
      if (StatusRequest.success == statusRequest) {
        print('im in forgetpasscontro  if (StatusRequest.success == statusRequest) ');
        var status_code=response['status_code'];
        print('$status_code statussssssssssss');

        if (response['status_code'] == 200) {
          print('im in forgetpasscontro if (response[status_code] == "200")');
          // data.addAll(response['data']);
          Get.toNamed(AppRoutes.verfiyCodeResetPassword, arguments: {"email": email.text});
        } else {
          //String message=response['mesaage'];
          print('mesaaaaaaaaaage in dialog in forgo conrtoller---- message');
          showCustomDialogWarning("Email Not Found.");
          //Get.defaultDialog(title: "ُWarning", middleText: "Email Not Found");
          statusRequest = StatusRequest.failure;
        }
      }
      update();
    }

   
  }

  @override
  void onInit() {
    email = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    super.dispose();
  }
}