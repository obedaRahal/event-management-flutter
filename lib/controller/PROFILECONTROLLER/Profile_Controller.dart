import 'package:event_management/controller/PROFILECONTROLLER/Favorite_Controller.dart';
import 'package:event_management/controller/PROFILECONTROLLER/WalletController.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

abstract class ProfileController extends GetxController {
  slider();
  onChange(int index);
}

class ProfileControllerImp extends ProfileController {
  FavoriteControllerImp favoriteControllerImp =
      Get.put(FavoriteControllerImp());
  WalletControllerImpl walletControllerImpl = Get.put(WalletControllerImpl());

  late PageController pageController;
  int currentPage = 0;
  @override
  slider() {
    pageController.animateToPage(currentPage,
        duration: const Duration(milliseconds: 900), curve: Curves.easeInOut);
  }

  @override
  onChange(index) {
    currentPage = index;
    if (index == 2) {
      favoriteControllerImp.getData();
    }
    if (index == 3) {
      walletControllerImpl.getListOfWallet();
    }
    update();
  }

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }
}
