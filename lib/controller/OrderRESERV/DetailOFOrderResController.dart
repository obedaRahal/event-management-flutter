// ignore_for_file: non_constant_identifier_names, avoid_print, prefer_const_constructors, deprecated_member_use

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/controller/OrderRESERV/OrderReservationController.dart';
import 'package:event_management/model/ForOrderRes/BillModel.dart';
import 'package:event_management/model/ForOrderRes/DetailsEventModel.dart';
import 'package:event_management/model/ForOrderRes/GeneralEventModel.dart';
import 'package:event_management/model/ForOrderRes/SupplementsModel.dart';
import 'package:event_management/model/RESERVATION/FoDrAcByItemModel.dart';
import 'package:event_management/services/OrderRES/MINE/GetGeneralData.dart';
import 'package:event_management/services/OrderRES/MINE/OrderReservationSortedData.dart';
import 'package:event_management/services/OrderRES/MINE/SuplemmentData.dart';
import 'package:event_management/services/OrderRES/MINE/UpdateEventDatailData.dart';
import 'package:event_management/services/OrderRES/MINE/supplementData/removeItemSupplementData.dart';
import 'package:event_management/services/OrderRES/PUBLIC/EventPublicData.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class DetailOFOrderResController extends GetxController {
  getGeneraldata();
  getDetailsdata();
  getFoodSupplement();
  getDrinkSupplement();
  getAccessorySupplement();
  getBill();
}

class DetailOFOrderResControllerImpl extends DetailOFOrderResController {
  late TextEditingController numOfInv;
  late TextEditingController invType;
  late TextEditingController desc;

  late bool isMineSelected;
  late int orderId;

  late StatusRequest statusRequest = StatusRequest.none;

  FoDrAcByItemModel? foDrAcByItemModel;

  bool closeFood = false;
  bool closeDrink = false;
  bool closeAccessory = false;

  void toggleCloseFood() {
    closeFood = !closeFood;
    update();
  }

  void toggleCloseDrink() {
    closeDrink = !closeDrink;
    update();
  }

  void toggleCloseAccessory() {
    closeAccessory = !closeAccessory;
    update();
  }

  List<SupplementsModel> closingArray = [];

  void decrementFoodQuantity(int index, String type) {
    if (ListFoodSupplement[index].quantity! > 1) {
      ListFoodSupplement[index].quantity =
          ListFoodSupplement[index].quantity! - 1;
      updateItemFromSupplement(ListFoodSupplement[index].id!, type,
          ListFoodSupplement[index].quantity!);
      update();
    }
  }

  void incrementFoodQuantity(int index, String type) {
    ListFoodSupplement[index].quantity =
        ListFoodSupplement[index].quantity! + 1;
    updateItemFromSupplement(ListFoodSupplement[index].id!, type,
        ListFoodSupplement[index].quantity!);

    update();
  }

  void decrementDrinkQuantity(int index, String type) {
    if (ListDrinkSupplement[index].quantity! > 1) {
      ListDrinkSupplement[index].quantity =
          ListDrinkSupplement[index].quantity! - 1;
      updateItemFromSupplement(ListDrinkSupplement[index].id!, type,
          ListDrinkSupplement[index].quantity!);
      update();
    }
  }

  void incrementDrinkQuantity(int index, String type) {
    ListDrinkSupplement[index].quantity =
        ListDrinkSupplement[index].quantity! + 1;
    updateItemFromSupplement(ListDrinkSupplement[index].id!, type,
        ListDrinkSupplement[index].quantity!);
    update();
  }

  void decrementAccessoryQuantity(int index, String type) {
    if (ListAccessorySupplement[index].quantity! > 1) {
      ListAccessorySupplement[index].quantity =
          ListAccessorySupplement[index].quantity! - 1;
      updateItemFromSupplement(ListAccessorySupplement[index].id!, type,
          ListAccessorySupplement[index].quantity!);
      update();
    }
  }

  void incrementAccessoryQuantity(int index, String type) {
    ListAccessorySupplement[index].quantity =
        ListAccessorySupplement[index].quantity! + 1;
    updateItemFromSupplement(ListAccessorySupplement[index].id!, type,
        ListAccessorySupplement[index].quantity!);
    update();
  }

  GeneralEventModel? generalEventModel;
  GeneralData generalData = GeneralData(Get.find());
  @override
  getGeneraldata() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await generalData.getgenetalData(orderId);
    print("==========getGeneraldata============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response is! List) {
        generalEventModel = GeneralEventModel.fromJson(response);
        urlImage.add(generalEventModel?.picture1 ?? '');
        urlImage.add(generalEventModel?.picture2 ?? '');
        urlImage.add(generalEventModel?.picture3 ?? '');
        print(urlImage);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  DetailsEventModel? detailsEventModel;
  @override
  getDetailsdata() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await generalData.getDetailsData(orderId, 'details');
    print("==========getDetailsdata============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response is! List) {
        detailsEventModel = DetailsEventModel.fromJson(response);

        print(urlImage);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  SupplementsData supplementsData = SupplementsData(Get.find());
  SupplementsModel? supplementsModel;
  List<SupplementsModel> ListFoodSupplement = [];
  List<SupplementsModel> ListDrinkSupplement = [];
  List<SupplementsModel> ListAccessorySupplement = [];

  @override
  getFoodSupplement() async {
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await supplementsData.getFoodSupplemData(orderId, 'supplements/food');
    print("==========getFoodSupplement========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        ListFoodSupplement = response
            .map<SupplementsModel>(
                (eventJson) => SupplementsModel.fromJson(eventJson))
            .toList();
      } else {
        ListFoodSupplement.clear();
        print('am in getFoodByCaregory in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  getDrinkSupplement() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await supplementsData.getDrinkSupplemData(
        orderId, 'supplements/drinks');
    print(
        "==========getDrinkSupplement====$orderId====== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        ListDrinkSupplement = response
            .map<SupplementsModel>(
                (eventJson) => SupplementsModel.fromJson(eventJson))
            .toList();
      } else {
        ListDrinkSupplement.clear();
        print('am in getDrinkSupplement in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  getAccessorySupplement() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await supplementsData.getAccessorySupplemData(
        orderId, 'supplements/accessories');
    print("==========getAccessorySupplement========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        ListAccessorySupplement = response
            .map<SupplementsModel>(
                (eventJson) => SupplementsModel.fromJson(eventJson))
            .toList();
      } else {
        ListAccessorySupplement.clear();
        print('am in getAccessorySupplement in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  BillModel? billModel;
  @override
  getBill() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await generalData.getBillData(orderId);
    print("==========getBill========$orderId==== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response is! List) {
        billModel = BillModel.fromJson(response);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  UpdateEventSetailsData updateEventSetailsData =
      UpdateEventSetailsData(Get.find());
  updateDetails() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await updateEventSetailsData.updateDetails(
        orderId, invType.text, desc.text, numOfInv.text);
    print("==========updateDetails========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status_code'] == 200) {
        numOfInv.text = '';
        desc.text = '';
        getDetailsdata();
        //update();
        Get.snackbar('Success', response["message"],
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10));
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
      update();
    }
  }

  String QRImage = '';
  generateQR() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await generalData.getQRData(orderId, 'qr');
    print("==========generateQR============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status_code'] == 200) {
        QRImage = response['qr_code'];
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  Future<void> generatePDFFile() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await generalData.generatePDFData(orderId);

    print("==========generatePDFFile============ Controller $response ");

    statusRequest = handlingData(response);

    if (statusRequest == StatusRequest.pdfReceived) {
      print(
        'Operation completed successfully at details of order controller at pdf generate',
      );

      statusRequest = StatusRequest.failure;
    }

    update();
  }

  RemoveItemSupplementData removeItemSupplementData =
      RemoveItemSupplementData(Get.find());

  removeItemFromSupplement(int itemId, String type) async {
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await removeItemSupplementData.removeItem(orderId, itemId, type);
    print(
        "==========removeItem==itemId$itemId=====type$type===== Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        if (type == 'food') {
          getFoodSupplement();
          getBill();
          generatePDFFile();
        } else if (type == 'drink') {
          getDrinkSupplement();
          getBill();
          //generatePDFFile();
        } else if (type == 'accessory') {
          getAccessorySupplement();
          getBill();
          generatePDFFile();
        }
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

  updateItemFromSupplement(int itemId, String type, int quantity) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await removeItemSupplementData.updateItem(
        orderId, itemId, type, quantity);
    print("==========removeItem============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200) {
        if (type == 'food') {
          getFoodSupplement();
          getDrinkSupplement();
          getAccessorySupplement();
        } else if (type == 'drink') {
          getFoodSupplement();
          getDrinkSupplement();
          getAccessorySupplement();
        } else if (type == 'accessory') {
          getAccessorySupplement();
          getFoodSupplement();
          getDrinkSupplement();
        }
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

  OrderReservationSortedData orderReservationSortedData =
      OrderReservationSortedData(Get.find());
  OrderReservationControllerImpl orderReservationController =
      Get.find<OrderReservationControllerImpl>();

  deleteEvent() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await orderReservationSortedData.deleteEventData(orderId);
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success &&
        response['status_code'] == 200) {
      //orderResList.removeWhere((event) => event.id == eventId);
      print('delete reservation success');
      Get.back();
      Get.snackbar('Success', response["message"],
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10));
      orderReservationController.postToGetOrderReservation();
    } else {
      //postToGetOrderReservation();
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

  //////////////////////////////////public
  ///
  EventPublicData eventPublicData = EventPublicData(Get.find());
  getEventPublic() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await eventPublicData.detailsPUBLICData(orderId);
    print("==========EventPublicData============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response is! List) {
        print(response['num_people_joined']);
        // Parse the response data into the model
        generalEventModel = GeneralEventModel.fromJson(response);
        urlImage.add(generalEventModel?.photo_1 ?? '');
        urlImage.add(generalEventModel?.photo_2 ?? '');
        urlImage.add(generalEventModel?.photo_3 ?? '');
        print(urlImage);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  publicFoodSupplement() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await eventPublicData.getFoodSupplementPublic(
      orderId,
    );
    print(
        "=====orderId $orderId=====publicFoodSupplement========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      print(statusRequest);
      if (response is List) {
        ListFoodSupplement = response
            .map<SupplementsModel>(
                (eventJson) => SupplementsModel.fromJson(eventJson))
            .toList();
      } else {
        ListFoodSupplement.clear();
        print('am in publicFoodSupplement in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  publicDrinkSupplement() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await eventPublicData.getDrinkSupplementPublic(
      orderId,
    );
    print("==========publicDrinkSupplement========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      print(statusRequest);
      if (response is List) {
        ListDrinkSupplement = response
            .map<SupplementsModel>(
                (eventJson) => SupplementsModel.fromJson(eventJson))
            .toList();
      } else {
        ListDrinkSupplement.clear();
        print('am in publicDrinkSupplement in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  publicAccessorySupplement() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await eventPublicData.getAccessorySupplementPublic(
      orderId,
    );
    print(
        "==========publicAccessorySupplement========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      print(statusRequest);
      if (response is List) {
        ListAccessorySupplement = response
            .map<SupplementsModel>(
                (eventJson) => SupplementsModel.fromJson(eventJson))
            .toList();
      } else {
        ListAccessorySupplement.clear();
        print('am in publicAccessorySupplement in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  joinPublicEvent() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await eventPublicData.joinPublicEvent(
      orderId,
    );
    print("==========joinPublicEvent============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      getEventPublic();
      if (response['status_code'] == 200) {
        Get.snackbar('Success', response["message"],
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10));
      } else {
        Get.snackbar(
            'Failure',
            response != null
                ? response["message"]
                : 'Failed to submit comment and rate..Can\'t be empty',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
        statusRequest = StatusRequest.failure;
      }
      update();
    }
  }

  @override
  void onInit() {
    desc = TextEditingController();
    numOfInv = TextEditingController();
    invType = TextEditingController();

    orderId = Get.arguments['orderId'];
    isMineSelected = Get.arguments['isMineSelected'];
    if (isMineSelected) {
      generateQR();
      getGeneraldata();
      getDetailsdata();
      getFoodSupplement();
      getDrinkSupplement();
      getAccessorySupplement();
      getBill();
    }
    if (!isMineSelected) {
      getEventPublic();
      publicFoodSupplement();
      publicDrinkSupplement();
      publicAccessorySupplement();
    }

    super.onInit();
  }

  List urlImage = [];

  Duration parseDuration(String days, String time) {
    int daysInt = int.tryParse(days) ?? 0;
    List<String> timeParts = time.split(':');
    int hours = int.tryParse(timeParts[0]) ?? 0;
    int minutes = int.tryParse(timeParts[1]) ?? 0;
    return Duration(days: daysInt, hours: hours, minutes: minutes);
  }
}
