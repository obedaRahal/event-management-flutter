// ignore_for_file: file_names, avoid_print, prefer_const_constructors
import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/model/ForOrderRes/OrderReservationSortedModel.dart';
import 'package:event_management/services/OrderRES/MINE/OrderReservationSortedData.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class OrderReservationController extends GetxController {
  postToGetOrderReservation();
}

class OrderReservationControllerImpl extends OrderReservationController {
  bool isMineSelected = true;
  int isMineSelectedAsINT = 1;
  int orderId = 0;
  //String mineOrPublic='';
  StatusRequest? statusRequest;

   void toggleTab() {
    isMineSelected = !isMineSelected;
    print('isMineSelected is $isMineSelected');
    if (isMineSelected) {
      isMineSelectedAsINT = 1;
    } else {
      isMineSelectedAsINT = 2;
    }
    print('isMineSelectedAsINT $isMineSelectedAsINT');
    postToGetOrderReservation();

    update();
  }

  OrderReservationSortedData orderReservationSortedData =
      OrderReservationSortedData(Get.find());
  OrderReservationSortedModel? orderReservationSortedModel;
  List<OrderReservationSortedModel> orderResList = [];

  @override
  postToGetOrderReservation() async {
    statusRequest = StatusRequest.loading;
    update(['CartList']);  
    var response = await orderReservationSortedData
        .postToGetOrderReserv(isMineSelectedAsINT);
    print(
        "==========postToGetOrderReservation========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        print(statusRequest);
        // TotalPrice = response['total_price'];
        // TotalItems = response['total_Items'];
        orderResList = response
            .map<OrderReservationSortedModel>(
                (eventJson) => OrderReservationSortedModel.fromJson(eventJson))
            .toList();
      } else {
        orderResList.clear();
        print('am in getLitOfMyCart in else+$response');
        statusRequest = StatusRequest.failure;
      }
    } else {
      orderResList.clear();
    }
    update();
  }

  deleteEvent(int eventId) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await orderReservationSortedData.deleteEventData(eventId);
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success && response['status_code'] == 200) {
      orderResList.removeWhere((event) => event.id == eventId);
      Get.snackbar('Success', response["message"],
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10));
    } else {
      postToGetOrderReservation();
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
    update();
  }

  @override
  void onInit() {
    postToGetOrderReservation();
    super.onInit();
  }
}
