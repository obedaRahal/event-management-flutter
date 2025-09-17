import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/services/PROFILEDATA/General_Data.dart';
import 'package:event_management/services/service.dart';
import 'package:event_management/widgets/dialogWarning.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class GeneralDataController extends GetxController {
  saveGeneralData();
  // changeValue(String value);
  getGeneralInfo();
}

class GeneralDataControllerImp extends GeneralDataController {
  late TextEditingController aboutMe;
  late TextEditingController birthDate;
  late TextEditingController placeOfResidence;
  late TextEditingController gender;
  String? getAboutMe;
  Map getGeneral = {};
  MyServices myServices = Get.find();

  String dropDownValue = 'Male';
  StatusRequest statusRequest = StatusRequest.none;
  GeneralDataRem generalData = GeneralDataRem(Get.find());
  @override
  getGeneralInfo() async {
    statusRequest = StatusRequest.loading;
    var response = await generalData.getData();
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200 || response["status_code"] == 201) {
        //myServices.sharedPreferences.setString("about_me", response['about_me']);
        getGeneral.addAll({
          "about_me": response['about_me'],
          "birth_date": response['birth_date'],
          "place_of_residence": response['place_of_residence'],
          "gender": response['gender'],
          "profile_picture": response['profile_picture'],
        });
        print(getGeneral);
        print(dropDownValue);
      } else {
        showCustomDialogWarning(response['error']);
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }

  saveGeneralData() async {
    if (aboutMe.text.isEmpty ||
        birthDate.text.isEmpty ||
        placeOfResidence.text.isEmpty ||
        gender.text.isEmpty) {
      showCustomDialogWarning('All fields are required.');
      return;
    }

    statusRequest = StatusRequest.loading;
    print(statusRequest);
    print(aboutMe.text);
    print(birthDate.text);
    print(placeOfResidence.text);
    print(gender.text);
    update();

    var response = await generalData.postData(
        aboutMe.text, birthDate.text, placeOfResidence.text, gender.text);

    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200 || response["status_code"] == 201) {
        print('im in general_controller ${response["status_code"]}');
        getGeneralInfo();
        Get.delete<GeneralDataControllerImp>();
      } else {
        print("im in else in general contttt");
        showCustomDialogWarning(response['error']);
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    aboutMe = TextEditingController();
    birthDate = TextEditingController();
    placeOfResidence = TextEditingController();
    gender = TextEditingController();
    getGeneralInfo();
    print(dropDownValue);
  }

  @override
  void dispose() {
    aboutMe.dispose();
    birthDate.dispose();
    placeOfResidence.dispose();
    super.dispose();
  }
}
