// ignore_for_file: file_names, non_constant_identifier_names, avoid_print, prefer_const_constructors, unused_import

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/controller/OrderRESERV/DetailOFOrderResController.dart';
import 'package:event_management/model/RESERVATION/FoDrAcByItemModel.dart';
import 'package:event_management/services/OrderRES/MINE/supplementData/AddItemToSuppData.dart';
import 'package:event_management/services/favorite/AddItemToFav.dart';
import 'package:event_management/services/reservationData/AddItemToCardData.dart';
import 'package:event_management/services/reservationData/FoDrAcByCatigorydata.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class AddToSupplementController extends GetxController {}

class AddToSupplementControllerImpl extends AddToSupplementController {
  var selectedPriceIndex = 1;
  StatusRequest? statusRequest;
  int AllOrPrice = -1;

  late String itemType;
  late int categoryId;
  late int location_id;
  late int orderId;

  List<FoDrAcByItemModel> Food = [];

  void updateQuantity(int index, int quantity) {
    Food[index].quantity = quantity;
    update();
  }

  void decrementQuantity(int index) {
    if (Food[index].quantity! > 1) {
      Food[index].quantity = Food[index].quantity! - 1;
      update();
    }
  }

  void incrementQuantity(int index) {
    Food[index].quantity = Food[index].quantity! + 1;
    update();
  }

  void changeSelectedPriceIndex(int index) {
    selectedPriceIndex = index;
    update();
  }

  FoDrAcByCatigorydata foDrAcByCatigorydata = FoDrAcByCatigorydata(Get.find());
  getFoodByCaregory() async {
    statusRequest = StatusRequest.loading;

    update();
    var response =
        await foDrAcByCatigorydata.postToGetFoodByCat(categoryId, AllOrPrice);
    print("==========getFoodByCaregory========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        Food = response
            .map<FoDrAcByItemModel>(
                (eventJson) => FoDrAcByItemModel.fromJson(eventJson))
            .toList();
      } else {
        Food.clear();
        print('am in getFoodByCaregory in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  getDrinkyByCaregory() async {
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await foDrAcByCatigorydata.postToGetDrinkByCat(categoryId, AllOrPrice);
    print("==========getDrinkyCaregory========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        Food = response
            .map<FoDrAcByItemModel>(
                (eventJson) => FoDrAcByItemModel.fromJson(eventJson))
            .toList();
      } else {
        Food.clear();
        print('am in getDrinkyByCaregory in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  getAccesoryByCaregory() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await foDrAcByCatigorydata.postToGetAccByCat(
        categoryId, AllOrPrice, location_id);
    print("==========getAccesoryByCaregory========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        Food = response
            .map<FoDrAcByItemModel>(
                (eventJson) => FoDrAcByItemModel.fromJson(eventJson))
            .toList();
      } else {
        Food.clear();
        print('am in getAccesoryByCaregory in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  AddItemToFavData addItemToFavData = AddItemToFavData(Get.find());

  addItemToFav(int ItemId) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addItemToFavData.postItemTofav(ItemId, itemType);
    print("===========addItemToFav===== $response  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        onInit();
        Get.snackbar('Success', response["message"],
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));

        print(response["message"]);
      } else {
        Get.snackbar(
            'Failure',
            response != null
                ? response["error"]
                : 'Failed to submit comment and rate..Can\'t be empty',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  removeItemToFav(int ItemId) async {
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await addItemToFavData.postToRemoveItemrromfav(ItemId, itemType);
    print("===========removeItemToFav===== $response  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        onInit();
        Get.snackbar('Success', response["message"],
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));

        print(response["message"]);
      } else {
        Get.snackbar(
            'Failure',
            response != null
                ? response["error"]
                : 'Failed to submit comment and rate..Can\'t be empty',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  DetailOFOrderResControllerImpl orderReservationController =
      Get.find<DetailOFOrderResControllerImpl>();
  AddItemToSuppData addItemToSuppData = AddItemToSuppData(Get.find());
  addItemToSupp(int ItemId, int quant) async {
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await addItemToSuppData.postItem(orderId, ItemId, itemType, quant);
    print(
        "=======addItemToSupp====orderId$orderId====ItemId$ItemId=====itemType$itemType====quant$quant===== $response  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        Get.snackbar('Success', response["message"],
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));

        print(response["message"]);
        if (itemType == 'food') {
          orderReservationController.getFoodSupplement();
          orderReservationController.getBill();
          orderReservationController.generateQR();
        } else if (itemType == 'drink') {
          orderReservationController.getDrinkSupplement();
          orderReservationController.getBill();
          orderReservationController.generateQR();
        } else if (itemType == 'accessory') {
          orderReservationController.getAccessorySupplement();
          orderReservationController.getBill();
          orderReservationController.generateQR();
        }
      } else {
        Get.snackbar(
            'Failure',
            response != null
                ? response["error"]
                : 'Failed to submit comment and rate..Can\'t be empty',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    itemType = Get.arguments['itemType'];
    categoryId = Get.arguments['categoryId'];
    location_id = Get.arguments['location_id'];
    orderId = Get.arguments['orderId'];

    if (itemType == 'food') {
      getFoodByCaregory();
    } else if (itemType == 'drink') {
      getDrinkyByCaregory();
    } else if (itemType == 'accessory') {
      getAccesoryByCaregory();
    }
    super.onInit();
  }
}
