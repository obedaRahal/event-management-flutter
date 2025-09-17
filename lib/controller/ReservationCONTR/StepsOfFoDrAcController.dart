// ignore_for_file: non_constant_identifier_names

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/model/RESERVATION/StepsOfFoDrAccModel.dart';
import 'package:event_management/services/reservationData/StepsOfFoDrAccData.dart';
import 'package:event_management/services/service.dart';
import 'package:get/get.dart';

abstract class StepsOfFoDrAcController extends GetxController {
  getListFoodStp();
  getListDrinkStp();
  getListAccessoryStp();
}

class StepsOfFoDrAcControllerImpl extends StepsOfFoDrAcController {
  MyServices myServices = Get.find();
  late StatusRequest statusRequest = StatusRequest.none;
  late int selectedLocationId;
  late int selectedHostId;
  late int selectedEventId;
   String TitleOfNextScreen='';
   late int categoryItemId=0;

  StepsOfFoDrAccModel? stepsOfFoDrAccModel;

  StepsOfFoDrAccData stepsOfFoDrAccData = StepsOfFoDrAccData(Get.find());
  List<StepsOfFoDrAccModel> ListOfFood = [];
  List<StepsOfFoDrAccModel> ListOfDrink = [];
  List<StepsOfFoDrAccModel> ListOfAccessory = [];

  @override
  getListFoodStp() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await stepsOfFoDrAccData.getdataFoodStep(selectedHostId);
    print("==========getListFoodStp========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        ListOfFood = response
            .map<StepsOfFoDrAccModel>(
                (eventJson) => StepsOfFoDrAccModel.fromJson(eventJson))
            .toList();
      } else {
        ListOfFood.clear();
        print('am in getCommentAccordingStar in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  getListDrinkStp() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await stepsOfFoDrAccData.getdataDrinkStep(selectedHostId);
    print("==========getListDrinkStp========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        ListOfDrink = response
            .map<StepsOfFoDrAccModel>(
                (eventJson) => StepsOfFoDrAccModel.fromJson(eventJson))
            .toList();
      } else {
        ListOfDrink.clear();
        print('am in getCommentAccordingStar in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  getListAccessoryStp() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await stepsOfFoDrAccData.getdataAccessoryStep(selectedEventId,selectedHostId);
    print("==========getListAccessoryStp========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        ListOfAccessory = response
            .map<StepsOfFoDrAccModel>(
                (eventJson) => StepsOfFoDrAccModel.fromJson(eventJson))
            .toList();
      } else {
        ListOfAccessory.clear();
        print('am in getListAccessoryStp in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    selectedLocationId = Get.arguments['index'] ?? 0;
    selectedHostId = Get.arguments['SelectedHost'] ?? 0;
    selectedEventId = Get.arguments['selectedEventId'] ?? 0;
    super.onInit();
    getListFoodStp();
    getListDrinkStp();
    getListAccessoryStp();
  }
}
