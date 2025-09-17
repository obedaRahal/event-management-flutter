//import 'package:ecommerce_manegmeant_system/core/constatn/app_routes.dart';
//import 'package:ecommerce_manegmeant_system/core/services/services.dart';
//import 'package:ecommerce_manegmeant_system/data/data_source/static/onboarding.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/services/service.dart';
import 'package:event_management/view/onbarding/onboardingList.dart';
import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

abstract class OnboardingController extends GetxController {
  next();
  onchanged(int index);
}

class OnboardingControllerImp extends OnboardingController {
  late PageController pagecontroller;
  int currentpage = 0;
  MyServices myServices = Get.find();
  @override
  next() {
    currentpage++;
    if (currentpage > onBoardingList.length - 1) {
      myServices.sharedPreferences.setString("onboarding", "1");
      Get.offNamed(AppRoutes.logo);
    } else {
      pagecontroller.animateToPage(currentpage,
          duration: const Duration(milliseconds: 900), curve: Curves.easeInOut);
    }
  }

  @override
  onchanged(int index) {
    currentpage = index;
    update();
  }

  @override
  void onInit() {
    pagecontroller = PageController();
    super.onInit();
  }
}
