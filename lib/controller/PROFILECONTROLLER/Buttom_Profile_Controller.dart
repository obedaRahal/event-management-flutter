import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/services/authData/log_out_data.dart';
import 'package:event_management/services/service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class BottomProfileController extends GetxController {
  deletAcount();
  logout();
}

class BottomProfileControllerImp extends BottomProfileController {
  LogoutData logoutData = LogoutData(Get.find());
  List data = [];
  late StatusRequest statusRequest;
  MyServices myServices = Get.find();
  String? token;

  @override
  void onInit() {
    token = myServices.sharedPreferences.get('token') as String?;
    super.onInit();
  }

  @override
  logout() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await logoutData.logOut(token!);
    statusRequest = handlingData(response);
    print(statusRequest);

    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        print('im at logout at 200 status');
        // Delete the token after successful logout
        await deleteToken();
        Get.offAllNamed(AppRoutes.onboardingScreen);
        print('Successfully logged out and token deleted');
      } else {
        statusRequest = StatusRequest.failure;
      }
    }

    update();
  }

  @override
  deletAcount() async {
    print('dellet acount');
    statusRequest = StatusRequest.loading;
    update();
    var response = await logoutData.deletAcountData();
    statusRequest = handlingData(response);
    print(statusRequest);

    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        // Delete the token after account deletion
        await deleteToken();
        print('im at logout at 200 status');
        Get.offAllNamed(AppRoutes.onboardingScreen);
        Get.snackbar(
          '!!',
          response['message'],
          backgroundColor: Colors.red,
          icon: const Icon(Icons.delete_forever),
          colorText: Colors.white,
        );
        print('Account deletion requested and token deleted');
      } else {
        statusRequest = StatusRequest.failure;
      }
    }

    update();
  }

  Future<void> deleteToken() async {
    await myServices.sharedPreferences.remove("token");
  }
}
