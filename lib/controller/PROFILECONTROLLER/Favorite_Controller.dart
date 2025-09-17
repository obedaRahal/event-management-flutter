// ignore_for_file: avoid_print

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/services/PROFILEDATA/Favorite_Data.dart';
import 'package:event_management/services/service.dart';
import 'package:event_management/widgets/dialogWarning.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class FavoriteController extends GetxController {
  removeItem(int index, index2, String type);
  getData();
  removeLocation(index, String type);
}

class FavoriteControllerImp extends FavoriteController {
  FavoriteData favoriteData = FavoriteData(Get.find());
  StatusRequest statusRequest = StatusRequest.none;
  List favorite = [];
  MyServices myServices = Get.find();
  String? token;
  @override
  removeItem(index2, index, type) {
    var newIndex = index.toString();
    Get.dialog(
      AlertDialog(
        title: const Text("do you want already delete?"),
        actions: [
          ElevatedButton(
            onPressed: () {
              favorite.removeAt(index2);
              removeLocation(newIndex, type);
              update();
              Get.back();
            },
            child: const Text('ok'),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
            },
            child: Text('cancel'),
          ),
        ],
      ),
    );
  }

  @override
  @override
  getData() async {
    statusRequest = StatusRequest.loading;
    update();
    print("favorite controller 11111 ");

    favorite.clear();

    var response = await favoriteData.getData();
    print("after request");

    statusRequest = handlingData(response);
    print(statusRequest);
    print('11111111111111111111111111');

    if (StatusRequest.success == statusRequest) {
      print('done');
      if (response is List) {
        favorite.clear();
        favorite.addAll(response);
        print(favorite);
      } else {
        print("im in else in favorite contttt");

        statusRequest = StatusRequest.failure;
      }
    } else {
      statusRequest = StatusRequest.failure;
    }
    update();
  }

  @override
  removeLocation(index, type) async {
    var newIndex = index.toString();
    statusRequest = StatusRequest.loading;
    print(statusRequest);
    update();
    print(index);
    print(type);
    var response = await favoriteData.removeData(newIndex, type);
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      //print(response.body);
      if (response["status_code"] == 200 || response["status_code"] == 201) {
        getData();
        showCustomDialogWarning(response['message']);
      } else {
        print("im in else in privacy data contttt");
        //print(response.body);
        favorite.clear();
        getData();
        print(response['error']);
        showCustomDialogWarning(response['error']);
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    getData();
    super.onInit();
  }
}
