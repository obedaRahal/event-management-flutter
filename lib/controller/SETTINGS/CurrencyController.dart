
// ignore_for_file: must_call_super

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/services/SETTINGS/CurrencyData.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class CurrencyController extends GetxController {
  getCurrency();
  updateCurrency(String type);
  newIndexColor(index);
  saveColor();
}

class CurrencyControllerImp extends CurrencyController {
  int? newIndex;
  String? currency;
  List currencyData = [
    {'currency': 'Dollar', 'index': 0},
    {'currency': 'Euro', 'index': 1},
    {'currency': 'Syrian Pound', 'index': 2},
    {'currency': 'AED', 'index': 3},
  ];
  PostCurrencyData dataCurrency = PostCurrencyData(Get.find());

  late StatusRequest statusRequest;
  @override
  saveColor() {
    if (currency == 'USD') {
      newIndex = 0;
    } else if (currency == 'EUR') {
      newIndex = 1;
    } else if (currency == 'SYP') {
      newIndex = 2;
    } else if (currency == 'AED') {
      newIndex = 3;
      print('newIndex = ${newIndex}');
    }
  }

  @override
  getCurrency() async {
    print('iam in getCurrency');
    statusRequest = StatusRequest.loading;
    print(statusRequest);
    var response = await dataCurrency.getLang();
    statusRequest = handlingData(response);
    print('after response');
    print(statusRequest);
    if (StatusRequest.success == statusRequest) {
      if (1 == 1) {
        print('done');
        currency = response['Preferred_Currency'];
        print(response['Preferred_Currency']);
        print(currency);
        saveColor();
      } else {
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }

  @override
  updateCurrency(type) async {
    print('iam in update currency');
    statusRequest = StatusRequest.loading;
    print(statusRequest);
    var response = await dataCurrency.postDataCurrency(type);
    statusRequest = handlingData(response);
    print('after response');
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        print('done');
        getCurrency();
        Get.snackbar('CURRENCY', response['message'],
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
  newIndexColor(index) {
    newIndex = index;
    update();
    print(newIndex);
  }

  @override
  void onInit() {
    getCurrency();
  }
}
