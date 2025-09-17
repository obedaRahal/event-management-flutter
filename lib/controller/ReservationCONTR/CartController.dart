// ignore_for_file: non_constant_identifier_names, avoid_print, prefer_const_constructors, unused_import, file_names

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/model/RESERVATION/CartModel.dart';
import 'package:event_management/model/RESERVATION/FoDrAcByItemModel.dart';
import 'package:event_management/services/reservationData/MyCartData.dart';
import 'package:event_management/services/reservationData/UpdateQuanOfItemData.dart';
import 'package:event_management/services/reservationData/deleteAllItemsData.dart';
import 'package:event_management/services/reservationData/removeItemData.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class CartController extends GetxController {
  getLitOfMyCart();
}

class CartControllerImpl extends CartController {
  var selectedElementIndex = 1;
  StatusRequest? statusRequest;
  String ElementType = 'all';
  String TotalPrice = '';
  int TotalItems = 0;

  late int  selectedLocationId;

  MyCartData myCartData = MyCartData(Get.find());
  RemoveItemData removeItemData = RemoveItemData(Get.find());
  DeleteAllItemsData deleteAllItemsData = DeleteAllItemsData(Get.find());
  UpdateItemData updateItemData = UpdateItemData(Get.find());

  List<CartModel> CartList = [];

  void changeSelectedElementIndex(int index, String type) {
    selectedElementIndex = index;
    ElementType = type;
    getLitOfMyCart();
    update(['elementIndex']);
  }

  void decrementQuantity(int index, String type) {
    if (CartList[index].numOfItem! > 1) {
      print(index);
      CartList[index].numOfItem = CartList[index].numOfItem! - 1;
      CartList[index].quantity = CartList[index].numOfItem;
      updateQuantityOfItem(CartList[index].id!,type, CartList[index].quantity!);

      update(['CartList']);
    }
  }

  void incrementQuantity(int index,String type) {
    CartList[index].numOfItem = CartList[index].numOfItem! + 1;
    CartList[index].quantity = CartList[index].numOfItem;
    if(type!= 'accessory')
    {updateQuantityOfItem(CartList[index].id!,type, CartList[index].quantity!);}
    else
    {
      updateQuantityOfItemForAccessory(CartList[index].id!,type, CartList[index].quantity!);
    }
    update(['CartList']);
  }

  @override
  getLitOfMyCart() async {
    statusRequest = StatusRequest.loading;
    update(['CartList']); // Notify the builder to show loading state
    var response = await myCartData.postToGetFoodByCat(ElementType);
    print("==========getLitOfMyCart========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['data'] is List) {
        print(statusRequest);
        TotalPrice = response['total_price'];
        TotalItems = response['total_Items'];
        CartList = (response['data'] as List)
            .map<CartModel>(
                (eventJson) => CartModel.fromJson(eventJson))
            .toList();
      } else {
        CartList.clear();
        TotalPrice = '';
        TotalItems = 0;
        print('am in getLitOfMyCart in else+$response');
        statusRequest = StatusRequest.failure;
      }
    } else {
      CartList.clear();
    }
    update(['CartList']); // Notify the builder to show the updated data
  }

  removeItem(int itemId ,String type) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await removeItemData.delData(itemId, type);
    print("==========removeItem============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        getLitOfMyCart();
        TotalPrice = '';
        TotalItems = 0;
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

  removeItemButAccessory(int itemId ,String type) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await removeItemData.delDataButAccessory(itemId, type ,selectedLocationId);
    print("==========removeItem============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        getLitOfMyCart();
        TotalPrice = '';
        TotalItems = 0;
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

  deleteAllItems() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await deleteAllItemsData.delData();
    print("===========deleteAllItems===== $response  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        getLitOfMyCart();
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

  updateQuantityOfItem(int ItemId,String type, int quantity) async {
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await updateItemData.UpdateItem(ItemId, type, quantity);
    print("==========updateQuantityOfItem============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        getLitOfMyCart();
        TotalPrice = '';
        TotalItems = 0;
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

  updateQuantityOfItemForAccessory(int ItemId,String type, int quantity) async {
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await updateItemData.UpdateItemButAccessory(ItemId, type, quantity ,selectedLocationId);
    print("==========updateQuantityOfItem============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        getLitOfMyCart();
        TotalPrice = '';
        TotalItems = 0;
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
    getLitOfMyCart();
    selectedLocationId=Get.arguments['selectedLocationId'];
    super.onInit();
  }
}
