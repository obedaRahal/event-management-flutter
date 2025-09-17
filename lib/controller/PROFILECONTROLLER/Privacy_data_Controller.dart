
import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/services/PROFILEDATA/PrivacyData.dart';
import 'package:event_management/widgets/dialogWarning.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class PrivacyDataController extends GetxController {
  savePrivacyData();
  getPrivacyData1();
}

class PrivacyDataControllerImp extends PrivacyDataController {
  late TextEditingController userName;
  late TextEditingController email;
  late TextEditingController phoneNumber;
  late TextEditingController password;
  Map getPrivacy = {};
  StatusRequest statusRequest = StatusRequest.none;
  PrivacyDataRem privacyDataRem = PrivacyDataRem(Get.find());

  @override
  getPrivacyData1() async {
    statusRequest = StatusRequest.loading;
    print('nour');
    var response = await privacyDataRem.getData();
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200 || response["status_code"] == 201) {
        getPrivacy.addAll({
          "name": response['name'],
          "email": response['email'],
          "phone_number": response['phone_number'],
          "profile_picture": response['profile_picture'],
        });
        print(getPrivacy);
      } else {
        showCustomDialogWarning(response['error']);
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }

  @override
  savePrivacyData() async {
    statusRequest = StatusRequest.loading;
    print(statusRequest);
    update();
    print(userName);
    print(email);
    print(phoneNumber);
    print(password);
    var response = await privacyDataRem.postData(
        userName.text, email.text, phoneNumber.text, password.text);
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      //print(response.body);
      if (response["status_code"] == 200 || response["status_code"] == 201) {
        getPrivacyData1();
        Get.delete<PrivacyDataControllerImp>();
      } else {
        print("im in else in privacy data contttt");
        //print(response.body);
        print(response['error']);
        showCustomDialogWarning(response['error']);
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    userName = TextEditingController();
    email = TextEditingController();
    phoneNumber = TextEditingController();
    password = TextEditingController();
    getPrivacyData1();
    print('111111111111111111111111111111111');
    super.onInit();
  }

  @override
  void dispose() {
    userName.dispose();
    email.dispose();
    phoneNumber.dispose();
    password.dispose();
    super.dispose();
  }
}
