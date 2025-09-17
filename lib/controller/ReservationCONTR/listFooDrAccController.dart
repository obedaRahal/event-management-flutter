// ignore_for_file: camel_case_types, non_constant_identifier_names, avoid_print, prefer_const_constructors

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/model/RESERVATION/FoDrAcByItemModel.dart';
import 'package:event_management/services/favorite/AddItemToFav.dart';
import 'package:event_management/services/reservationData/AddItemToCardData.dart';
import 'package:event_management/services/reservationData/FoDrAcByCatigorydata.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class listFooDrAccController extends GetxController {
  getFoodByCaregory();
  getDrinkyByCaregory();
  getAccesoryByCaregory();
}

class listFooDrAccControllerImpl extends listFooDrAccController {
  var selectedPriceIndex = 1;
  late String TitleOfTheCategoryPage;
  late int categoryItemId;
  late int selectedLocationId;

  //bool isFav=false;

  late int caseid;

  late String TypeOfItem;

  StatusRequest? statusRequest;
  int AllOrPrice = -1;

  FoDrAcByCatigorydata foDrAcByCatigorydata = FoDrAcByCatigorydata(Get.find());
  FoDrAcByItemModel? foDrAcByItemModel;

  List<FoDrAcByItemModel> Food = [];

  AddItemToCardData addItemToCardData = AddItemToCardData(Get.find());
  AddItemToFavData addItemToFavData = AddItemToFavData(Get.find());

  //List<TextEditingController> controllers = [];

  void updateQuantity(int index, int quantity) {
    Food[index].quantity = quantity;
    update(['food']);
  }

  void decrementQuantity(int index) {
    if (Food[index].quantity! > 1) {
      Food[index].quantity = Food[index].quantity! - 1;
      update(['food']);
    }
  }

  void incrementQuantity(int index) {
    Food[index].quantity = Food[index].quantity! + 1;
    update(['food']);
  }

  void changeSelectedPriceIndex(int index) {
    selectedPriceIndex = index;
    update(['priceIndex']);
  }

  @override
  getFoodByCaregory() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await foDrAcByCatigorydata.postToGetFoodByCat(
        categoryItemId, AllOrPrice);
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
    update(['food']);
  }

  @override
  getDrinkyByCaregory() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await foDrAcByCatigorydata.postToGetDrinkByCat(
        categoryItemId, AllOrPrice);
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
        print('am in getFoodByCaregory in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update(['food']);
  }

  @override
  getAccesoryByCaregory() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await foDrAcByCatigorydata.postToGetAccByCat(
        categoryItemId, AllOrPrice, selectedLocationId);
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
    update(['food']);
  }

  addItemToCart(int ItemId, int quant) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addItemToCardData.postItem(ItemId, TypeOfItem, quant);
    print("===========addItemToCart===== $response  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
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

  addItemToCartButAccessory(int ItemId, int quant) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addItemToCardData.postItemAccessory(
        ItemId, TypeOfItem, quant, selectedLocationId);
    print("===========addItemToCartButAccessory===== $response  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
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

  addItemToFav(int ItemId) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addItemToFavData.postItemTofav(ItemId, TypeOfItem);
    print("===========addItemToFav==TypeOfItem$TypeOfItem=== $response  ");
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
        await addItemToFavData.postToRemoveItemrromfav(ItemId, TypeOfItem);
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

  @override
  void onInit() {
    if (Get.arguments != null &&
        Get.arguments.containsKey('TitleOfTheCategoryPage')) {
      TitleOfTheCategoryPage = Get.arguments['TitleOfTheCategoryPage'];
    } else {
      TitleOfTheCategoryPage = 'Default Title';
    }
    categoryItemId = Get.arguments['categoryItemId'] ?? 0;
    caseid = Get.arguments['casesId'] ?? 'casesId';
    TypeOfItem = Get.arguments['TypeOfItem'] ?? 'TypeOfItem';

    selectedLocationId = Get.arguments['selectedLocationId'] ?? 0;

    switch (caseid) {
      case 1:
        getFoodByCaregory();
        break;
      case 2:
        getDrinkyByCaregory();
        break;
      case 3:
        getAccesoryByCaregory();
        break;
      default:
        // xdfdfb
        break;
    }

    super.onInit();
  }
}
