// ignore_for_file: prefer_const_constructors

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/services/reservationData/AddItemToCardData.dart';
import 'package:event_management/services/searchDATA/foodData.dart';
import 'package:event_management/services/service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class FoodSearchController extends GetxController {
  addAmount(index);
  minesAmount(index);
  getFoodSearchData(String value);
  addToFavorite();
  searchInFood();
  allPrice(index);
}

class FoodSearchControllerImp extends FoodSearchController {
  List foodData = [];
  MyServices myServices = Get.find();
  late StatusRequest statusRequest;
  SearchFoodData searchFoodData = SearchFoodData(Get.find());
  int quantttt = 1;

  @override
  addAmount(index) {
    foodData[index]['amount'] = (foodData[index]['amount'] ?? 1) + 1;

    quantttt = foodData[index]['amount'];
    update();
  }

  @override
  minesAmount(index) {
    if (foodData[index]['amount'] > 1) {
      foodData[index]['amount']--;
    }
    update();
  }

  @override
  getFoodSearchData(value) async {
    statusRequest = StatusRequest.loading;
    var response = await searchFoodData.getSearchFoodData('food', value);
    statusRequest = handlingData(response);

    if (StatusRequest.success == statusRequest) {
      if (response is List) {
        foodData.clear();
        // Initialize each item with an amount of 1
        foodData = response.map((item) {
          item['amount'] = 1; // Initialize amount to 1
          return item;
        }).toList();
      } else {
        foodData.clear();
        //showCustomDialogWarning(response['error']);
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  AddItemToCardData addItemToCardData = AddItemToCardData(Get.find());

  addItemToCart(int ItemId, int quant) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addItemToCardData.postItem(ItemId, 'food', quant);
    print(
        "=======itemId$ItemId====addItemToCart=====quant$quant====== $response  ");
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

  @override
  allPrice(index) {
    int price = int.parse(foodData[index]['price'].toString());
    int amount = foodData[index]['amount'];
    return (price * amount).toString();
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  addToFavorite() {
    throw UnimplementedError();
  }

  @override
  searchInFood() {
    throw UnimplementedError();
  }
}
