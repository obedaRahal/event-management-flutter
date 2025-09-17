
// ignore_for_file: unnecessary_brace_in_string_interps, prefer_const_constructors, avoid_print

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/services/reservationData/AddItemToCardData.dart';
import 'package:event_management/services/searchDATA/drinkData.dart';
import 'package:event_management/services/service.dart';
 import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class DrinkSearchController extends GetxController {
  addAmount(index);
  minesAmount(index);
  getDrinkData(String? value);
  addToFavorite();
  searchInDrink();
  allPrice(index);
}

class DrinkSearchControllerImp extends DrinkSearchController {
  //int amount = 0;
  String type = 'drink';
  List drinkData = [];
  MyServices myServices = Get.find();
  late StatusRequest statusRequest;
  SearchDrinkData searchDrinkData = SearchDrinkData(Get.find());
  int quantttt=1;

@override
  addAmount(index) {
    drinkData[index]['amount'] = (drinkData[index]['amount'] ?? 1) + 1;

   quantttt= drinkData[index]['amount'];
    update();
  }

  @override
  minesAmount(index) {
    if (drinkData[index]['amount'] > 1) {
      drinkData[index]['amount']--;
    }
    update();
  }
  // @override
  // addAmount(index) {
  //   amount++;
  //   update();
  //   print(amount);
  // }

  @override
  addToFavorite() {
    throw UnimplementedError();
  }

  @override
  getDrinkData(value) async {
    print('get_food_data');
    print(value);
    print(type);
    statusRequest = StatusRequest.loading;
    var response = await searchDrinkData.getSearchDrinkData('drink', value);
    print('controller after response');
    statusRequest = handlingData(response);
    print(statusRequest);
    if (StatusRequest.success == statusRequest) {
      if (response is List) {
        drinkData.clear();
        drinkData=response.map((item){
          item['amount']=1;
          return item;
        }).toList();
        // if (drinkData.isNotEmpty) {
        //   drinkData.clear();
        //   drinkData.addAll(response);
        //   print(drinkData);
        // }
        // print(response);
        // drinkData.addAll(response);
        // print('iam in food search controller ${drinkData}');
      } else {
        drinkData.clear();
        //showCustomDialogWarning(response['error']);
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }

  AddItemToCardData addItemToCardData = AddItemToCardData(Get.find());

  addItemToCart(int ItemId, int quant) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await addItemToCardData.postItem(ItemId, 'drink', quant);
    print("=======itemId$ItemId====addItemToCart=====quant$quant====== $response  ");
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
    int price = int.parse(drinkData[index]['price'].toString());
    int amount = drinkData[index]['amount'];
    return (price * amount).toString();
  }


  // @override
  // allPrice(index) {
  //   //int? price = FoodSearchList[index].price;
  //   //int all = price! * amount;
  //  // return all.toString();
  // }

  @override
  void onInit() {
    //drinkData;
    //print(type);
    super.onInit();
  }
  
  @override
  searchInDrink() {
    throw UnimplementedError();
  }


}
