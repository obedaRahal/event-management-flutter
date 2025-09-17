// ignore_for_file: unnecessary_const, file_names, avoid_renaming_method_parameters

import 'package:event_management/controller/OrderRESERV/OrderReservationController.dart';
import 'package:event_management/view/SEARCH/main_search.dart';
import 'package:event_management/view/SettingsFolder/SettingsScreen.dart';
import 'package:event_management/view/home/home.dart';
import 'package:event_management/view/navbarIcon/RESERV/OrderReservationScreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

abstract class NavBarController extends GetxController {
  changePage(int currentPage);
}

class NavBarControllerImpl extends NavBarController {
  int currentPage = 0;
  List<Widget> listPage = [
    const HomeScreen(),
    const OrderReservationScreen(),
    MainSearch(),
    Settings()
  ];

  @override
  changePage(int i) {
    if (currentPage != i) {
      Get.delete<OrderReservationControllerImpl>(force: true);
    }
    currentPage = i;
    update();
  }
}
