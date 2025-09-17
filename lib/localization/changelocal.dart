// ignore_for_file: unnecessary_import, prefer_const_constructors

import 'dart:ui';

import 'package:event_management/services/service.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';



class LocaleController extends GetxController {
  Locale? language;
  MyServices myservcontroller = Get.find();

  changelange(String langcode) {
    Locale locale = Locale(langcode);
    myservcontroller.sharedPreferences.setString("lang", langcode);
    Get.updateLocale(locale);
  }

  @override
  void onInit() {
    String? sharedpreflang = myservcontroller.sharedPreferences.getString("lang");
    if (sharedpreflang == "ar") {
      language = Locale("ar");
    } else if (sharedpreflang == "en") {
      language = Locale("en");
    } else {
      language = Locale(Get.deviceLocale!.languageCode);
    }
    super.onInit();
  }
}
