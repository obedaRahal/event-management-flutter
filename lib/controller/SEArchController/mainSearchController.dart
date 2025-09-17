
import 'package:event_management/controller/SEArchController/historySearchController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
 
abstract class MainSearchController extends GetxController {
  next2();
  onChange(int index);
}

class MainSearchControllerImp extends MainSearchController {
  late PageController pageController;
  int currentPageSearch = 0;
  String? page;
  @override
  next2() {
    pageController.animateToPage(currentPageSearch,
        duration: const Duration(milliseconds: 900), curve: Curves.easeInOut);
  }

  @override
  onChange(index) {
    currentPageSearch = index;
     if (index == 0) {
      // Replace the controller when navigating to the SearchHistory page
      Get.delete<HistorySearchControllerImp>(); // Delete the old instance
      Get.put(HistorySearchControllerImp()); // Create a new instance
    } else if (index == 1) {
      page = 'food';
    } else if (index == 2) {
      page = 'drink';
    } else if (index == 3) {
      page = 'accessory';
    } else if (index == 4) {
      page = 'location';
    }
    update();
  }

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }
}
