//import 'package:ecommerce_manegmeant_system/core/constatn/app_routes.dart';
//import 'package:ecommerce_manegmeant_system/core/services/services.dart';
// ignore_for_file: overridden_fields

import 'package:event_management/routes.dart';
import 'package:event_management/services/service.dart';
import 'package:event_management/view/auth/forgotpassword/verifyEmail_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class MyMiddelware extends GetMiddleware {
  MyServices myServices = Get.find();
  @override
  int? priority = 1;
  @override
  RouteSettings? redirect(String? route) {
    if (myServices.sharedPreferences.getString("onboarding") == "1") {
      return const RouteSettings(
        name: 
        
        //AppRoutes.sucsessRegistration
        AppRoutes.logo
        //AppRoutes.home
        //AppRoutes.NavBar
        //AppRoutes.NewPasswordScreenScreen
        );
    }
    return null;
  }
}
