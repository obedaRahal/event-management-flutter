// ignore_for_file: unused_import, file_names, non_constant_identifier_names, avoid_print, prefer_const_constructors

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/model/RESERVATION/DeclinedAccessory.dart';
import 'package:event_management/model/RESERVATION/DeclinedFoodDrinkModel.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/services/reservationData/DeclinedFoodDrinkData.dart';
import 'package:event_management/services/reservationData/addFoodAndDrinkToEventData.dart';
import 'package:event_management/services/reservationData/reservationData.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/dialog/dialog_route.dart';

abstract class ReservationLocatController extends GetxController {
  late int selectedLocationId;
  late int selectedHostId;
  late int selectedEventId;

  var currentStep = 0.obs;

  reservationMethod();
  addFoodAndDrinkToEventSupplements();
  addAccessoryToEventSupplements();
}

class ReservationLocatControllerImpl extends ReservationLocatController {
  GlobalKey<FormState> formState = GlobalKey<FormState>();
  StatusRequest? statusRequest;
  int? reservationEventId;

  late TextEditingController date;
  late TextEditingController desc;
  late TextEditingController startTime;
  late TextEditingController endTime;
  late TextEditingController numOfInv;
  late TextEditingController invType;

  ReservationData reservationData = ReservationData(Get.find());

  @override
  reservationMethod() async {
    var formdata = formState.currentState;
    if (formdata!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await reservationData.postdata(
          selectedLocationId,
          date.text,
          desc.text,
          startTime.text,
          endTime.text,
          numOfInv.text,
          invType.text,
          selectedEventId);
      print("=====reservationMethod========= $response  ");
      statusRequest = handlingData(response);
      if (StatusRequest.success == statusRequest) {
        var status_code = response['status_code'];
        print('$status_code statussssssssssss');

        if (response['status_code'] == 200 || response['status_code'] == 201) {
          reservationEventId = response['event_id'];
          Get.snackbar('Success', response["message"],
              backgroundColor: Colors.green,
              colorText: Colors.white,
              snackPosition: SnackPosition.TOP,
              margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
          moveToNextStep();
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
  }

  void moveToNextStep() {
    if (currentStep.value < 2) {
      currentStep.value++;
    }
  }

  void goToNextStep() {
    if (currentStep.value == 0) {
      if (formState.currentState!.validate()) {
        reservationMethod();
      }
    } else if (currentStep.value == 1) {
      addFoodAndDrinkToEventSupplements();
    } else {
      addAccessoryToEventSupplements();
    }
    update();
  }

  void goToBackStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
    }
    update();
  }

  AddFoodAndDrinkToEventData addFoodAndDrinkToEventData =
      AddFoodAndDrinkToEventData(Get.find());

  @override
  addFoodAndDrinkToEventSupplements() async {
    if (reservationEventId == null) {
      Get.snackbar('Error', 'Reservation event ID is not set.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
      return;
    }

    statusRequest = StatusRequest.loading;
    update();
    var response =
        await addFoodAndDrinkToEventData.postFoDrdata(reservationEventId!);
    print("=====addFoodAndDrinkToEventSupplements========= $response  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      var status_code = response['status_code'];
      print('$status_code statussssssssssss');

      if (response['status_code'] == 200 || response['status_code'] == 201) {
        Get.snackbar('Success', response["message"],
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
        moveToNextStep();
      } else if (response['status_code'] == 202) {
        Get.snackbar(
          'Success',
          response["message"],
          backgroundColor: Colors.grey,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          duration: Duration(seconds: 4),
          onTap: (snack) {
            print('dialog');
            getDeclinedFoodDrink();
          },
        );
        moveToNextStep();
      } else {
        Get.snackbar('Failure', response['error'],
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
  addAccessoryToEventSupplements() async {
    if (reservationEventId == null) {
      Get.snackbar('Error', 'Reservation event ID is not set.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
      return;
    }
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await addFoodAndDrinkToEventData.postAccesdata(reservationEventId!);
    print("=====addAccessoryToEventSupplements========= $response  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      var status_code = response['status_code'];
      print('$status_code statussssssssssss');

      if (response['status_code'] == 200 || response['status_code'] == 201) {
        Get.snackbar('Success', response["message"],
            backgroundColor: Colors.green,
            colorText: Colors.white,
            snackPosition: SnackPosition.TOP,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
        Get.offAllNamed(AppRoutes.NavBar);
      } else if (response['status_code'] == 202) {
        Get.snackbar(
          'Success',
          response["message"],
          backgroundColor: Colors.grey,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          onTap: (snack) {
            getDeclinedAccessory();
          },
        );

        Get.offAllNamed(AppRoutes.NavBar);
      } else {
        Get.snackbar('Failure', response['error'],
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
        statusRequest = StatusRequest.failure;
      }

      update();
    }
  }

  DeclinedFoodDrinkModel? declinedFoodDrinkModel;
  DeclinedFoodDrinkData declinedFoodDrinkData =
      (Get.put(DeclinedFoodDrinkData(Get.find())));
  List<Food> declinedFood = [];
  List<Drink> declinedDrink = [];

  getDeclinedFoodDrink() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await declinedFoodDrinkData.getData();
    print("=====getDeclinedFoodDrink========= $response  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      var status_code = response['status_code'];
      print('$status_code statussssssssssss');

      if (response is Map) {
        declinedFood = (response['food'] as List)
            .map<Food>((foodJson) => Food.fromJson(foodJson))
            .toList();
        declinedDrink = (response['drink'] as List)
            .map<Drink>((drinkJson) => Drink.fromJson(drinkJson))
            .toList();
        print('success getDeclinedFoodDrink');
        showDeclinedFoodDrinkDialog();
        print('success getDeclinedFoodDrink');
      } else {
        declinedFood.clear();
        Get.snackbar('Failure', 'Failed',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
        statusRequest = StatusRequest.failure;
      }

      update();
    }
  }

  DeclinedAccessoryModel? declinedAccessoryModel;
  List<DeclinedAccessoryModel> declinedAccessory = [];
  getDeclinedAccessory() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await declinedFoodDrinkData.getAccData();
    print("=====getDeclinedAccessory========= $response  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      //var status_code = response['status_code'];
      //print('$status_code statussssssssssss');

      if (response is List && response.isNotEmpty) {
        //declinedAccessory = response;
        declinedAccessory = response
            .map<DeclinedAccessoryModel>(
                (eventJson) => DeclinedAccessoryModel.fromJson(eventJson))
            .toList();
        print('success getDeclinedAccessory');
        showDeclinedAccessoryDialog();
        print('success getDeclinedAccessory');
      } else {
        declinedAccessory.clear();
        Get.snackbar('Failure', 'Failed',
            backgroundColor: Colors.red,
            colorText: Colors.white,
            snackPosition: SnackPosition.BOTTOM,
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
        statusRequest = StatusRequest.failure;
      }

      update();
    }
  }

  void setInddexToCurrentStep(int ind) {
    currentStep.value = ind;
  }

  @override
  void onInit() {
    selectedLocationId = Get.arguments['index'] ?? 0;
    selectedHostId = Get.arguments['SelectedHost'] ?? 0;
    selectedEventId = Get.arguments['selectedEventId'] ?? 0;

    date = TextEditingController();
    desc = TextEditingController();
    startTime = TextEditingController();
    endTime = TextEditingController();
    numOfInv = TextEditingController();
    invType = TextEditingController(text: 'Public');
    super.onInit();
  }

  @override
  void dispose() {
    date.dispose();
    desc.dispose();
    startTime.dispose();
    endTime.dispose();
    numOfInv.dispose();
    invType.dispose();
    super.dispose();
  }

  void showDeclinedFoodDrinkDialog() {
    if (declinedFood.isEmpty && declinedDrink.isEmpty) {
      Get.snackbar('Error', 'No data available',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
      return;
    }

    Get.dialog(
      AlertDialog(
        title: Text(
          'Declined Food and Drinks'.tr,
          style: TextStyle(
              fontFamily: 'OleoScript', fontSize: 22, color: AppColor.b),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (declinedFood.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 3, horizontal: 10),
                      child: Text('Food'.tr,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Poppins-Regular')),
                    ),
                    ...declinedFood.map((food) => ListTile(
                          leading: food.picture != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    food.picture!,
                                    height: 70.0,
                                    width: 90.0,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : null,
                          title: Text(
                            food.name ?? 'No name',
                            style: TextStyle(
                                color: Color(
                                  0xff585858,
                                ),
                                fontFamily: 'Poppins-Regular',
                                fontSize: 12),
                          ),
                        )),
                    Divider(
                      color: Color(0xffadadad),
                      thickness: 2,
                    )
                  ],
                ),
              if (declinedDrink.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Text('Drink'.tr,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Poppins-Regular')),
                    ),
                    ...declinedDrink.map((drink) => ListTile(
                          leading: drink.picture != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    drink.picture!,
                                    height: 70.0,
                                    width: 90.0,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : null,
                          title: Text(
                            drink.name ?? 'No name',
                            style: TextStyle(
                                color: Color(
                                  0xff585858,
                                ),
                                fontFamily: 'Poppins-Regular',
                                fontSize: 12),
                          ),
                        )),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  void showDeclinedAccessoryDialog() {
    if (declinedFood.isEmpty &&
        declinedDrink.isEmpty &&
        declinedAccessory.isEmpty) {
      Get.snackbar('Error', 'No data available',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          margin: EdgeInsets.symmetric(vertical: 10, horizontal: 10));
      return;
    }

    Get.dialog(
      AlertDialog(
        title: Text(
          'Declined Accessory'.tr,
          style: TextStyle(
              fontFamily: 'OleoScript', fontSize: 22, color: AppColor.b),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (declinedAccessory.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Text('Accessory'.tr,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Poppins-Regular')),
                    ),
                    ...declinedAccessory.map((accessory) => ListTile(
                          leading: accessory.picture != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    accessory.picture!,
                                    height: 70.0,
                                    width: 90.0,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : null,
                          title: Text(
                            accessory.name ?? 'No name',
                            style: TextStyle(
                                color: Color(0xff585858),
                                fontFamily: 'Poppins-Regular',
                                fontSize: 12),
                          ),
                        )),
                    Divider(
                      color: Color(0xffadadad),
                      thickness: 2,
                    )
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
