
import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/homeControllers/home_controller.dart';
import 'package:event_management/localization/changelocal.dart';
import 'package:event_management/services/SETTINGS/LanguageData.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class LanguageController extends GetxController {
  getLanguages();
  updateLanguage(String type);
  newIndexColor(index);
  saveColor();
}

class LanguageControllerImp extends LanguageController {
  int? newIndex;
  String? lang;
  List languageData = [
    {'language': 'English', 'index': 0},
    {'language': 'Arabic', 'index': 1},
    {'language': 'Chinese', 'index': 2},
    {'language': 'French', 'index': 3},
    {'language': 'German', 'index': 4},
    {'language': 'Hindi', 'index': 5},
    {'language': 'Russian', 'index': 6},
    {'language': 'Spanish', 'index': 7},
  ];
  PotLanguageData DataLang = PotLanguageData(Get.find());

  late StatusRequest statusRequest;
  @override
  getLanguages() async {
    print('iam in getLang');
    statusRequest = StatusRequest.loading;
    print(statusRequest);
    var response = await DataLang.getLang();
    statusRequest = handlingData(response);
    print('after response');
    print(statusRequest);
    if (StatusRequest.success == statusRequest) {
      if (1 == 1) {
        print('done');
        lang = response['Preferred_language'];
        print(lang);
        saveColor();
      } else {
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }

  LocaleController localeController = Get.find();
  HomeControllerImp homeControllerImp=Get.put(HomeControllerImp());
  @override
  updateLanguage(type) async {
    print('iam in updateLang');
    statusRequest = StatusRequest.loading;
    print(statusRequest);
    var response = await DataLang.postDataLang(type);
    statusRequest = handlingData(response);
    print('after response');
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        homeControllerImp.onInit();
        if (type == 'en') {
          localeController.changelange('en');
        } else if (type == 'ar') {
          localeController.changelange('ar');
        } else if (type == 'zh') {
          localeController.changelange('zh');
        } else if (type == 'fr') {
          localeController.changelange('fr');
        } else if (type == 'de') {
          localeController.changelange('de');
        } else if (type == 'hi') {
          localeController.changelange('hi');
        } else if (type == 'ru') {
          localeController.changelange('ru');
        } else if (type == 'es') {
          localeController.changelange('es');
        }
        print('done');
        getLanguages();
        Get.snackbar('language', response['message'],
            backgroundColor: AppColor.general,
            icon: const Icon(Icons.language),
            colorText: AppColor.settingsTitel);
      } else {
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }

  @override
  saveColor() {
    if (lang == 'en') {
      newIndex = 0;
    } else if (lang == 'ar') {
      newIndex = 1;
    } else if (lang == 'zh') {
      newIndex = 2;
    } else if (lang == 'fr') {
      newIndex = 3;
    } else if (lang == 'de') {
      newIndex = 4;
    } else if (lang == 'hi') {
      newIndex = 5;
    } else if (lang == 'ru') {
      newIndex = 6;
    } else if (lang == 'es') {
      newIndex = 7;
    }
    print('newIndex = ${newIndex}');
  }

  @override
  newIndexColor(index) {
    newIndex = index;
    print(newIndex);
    update();
  }

  @override
  void onInit() {
    getLanguages();
  }
}
