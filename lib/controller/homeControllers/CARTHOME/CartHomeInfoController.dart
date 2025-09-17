// ignore_for_file: non_constant_identifier_names, file_names, prefer_const_constructors

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/model/RESERVATION/FoDrAcByItemModel.dart';
import 'package:event_management/services/favorite/AddItemToFav.dart';
import 'package:event_management/services/homeData/CARDSOFHOME/GetAllItemsForCartHomeData.dart';
import 'package:event_management/services/reservationData/AddItemToCardData.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class CartHomeInfoController extends GetxController {}

class CartHomeInfoControllerImpl extends CartHomeInfoController {
  late String cartType;
  late bool notAccessory;

  var selectedPriceIndex = 1;
  StatusRequest? statusRequest;
  int AllOrPrice = -1;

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

  GetAllItemsForCartHomeData getAllItemsForCartHomeData =
      GetAllItemsForCartHomeData(Get.find());
  getAllFoodForCartHome() async {
    statusRequest = StatusRequest.loading;

    update();
    var response =
        await getAllItemsForCartHomeData.postToGetAllFooddata(AllOrPrice);
    print(
        "==========getAllFoodForCartHome======cartType$cartType==== Controller $response ");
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

  getAllDrinkForCartHome() async {
    statusRequest = StatusRequest.loading;

    update();
    var response =
        await getAllItemsForCartHomeData.postToGetAllDrinkdata(AllOrPrice);
    print(
        "==========getAllDrinkForCartHome=====cartType$cartType===== Controller $response ");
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

  getAllAccessoryForCartHome() async {
    statusRequest = StatusRequest.loading;

    update();
    var response =
        await getAllItemsForCartHomeData.postToGetAllAccessorydata(AllOrPrice);
    print(
        "==========getAllAccessoryForCartHome===cartType$cartType======= Controller $response ");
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

  AddItemToCardData addItemToCardData = AddItemToCardData(Get.find());

  addItemToCart(int ItemId, int quant) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addItemToCardData.postItem(ItemId, cartType, quant);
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

  AddItemToFavData addItemToFavData = AddItemToFavData(Get.find());

  addItemToFav(int ItemId) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addItemToFavData.postItemTofav(ItemId, cartType);
    print("===========addItemToFav===cartType$cartType== $response  ");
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
        await addItemToFavData.postToRemoveItemrromfav(ItemId, cartType);
    print("===========removeItemToFav=====cartType$cartType=== $response  ");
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
    cartType = Get.arguments['cartType'];
    notAccessory = Get.arguments['notAccessory'];
    if (cartType == 'food') {
      getAllFoodForCartHome();
    }
    if (cartType == 'drink') {
      getAllDrinkForCartHome();
    }
    if (cartType == 'accessory') {
      getAllAccessoryForCartHome();
    }
    super.onInit();
  }
}
