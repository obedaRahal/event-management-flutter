// ignore_for_file: file_names, non_constant_identifier_names, annotate_overrides, avoid_print

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/model/FORHOST/AlllocationsModel.dart';
import 'package:event_management/services/HostScreenData/GovernorateData.dart';
import 'package:event_management/services/HostScreenData/AllLocationsData.dart';
import 'package:event_management/services/service.dart';
import 'package:get/get.dart';

abstract class HostController extends GetxController {
  getListOfGovernorate();
  getAllLocationsData();
}

class HostControllerImpl extends HostController {
  MyServices myServices = Get.find();
  late StatusRequest statusRequest = StatusRequest.none;

  GovernorateData governorateData = GovernorateData(Get.find());
  List<String> governorateList = [];

  late int selectedhostIndex;
  late int selectedEventId;
  late String selectedHostToDisplayInNextScr;
  String nameOfGovernorate = 'null';

  AllLocationsData locationDetailData = AllLocationsData(Get.find());
  List<AllLocationsModel> AlllocationsList = [];

  void setSelectedGoveroratToBringLocationsByGoverorate(
      String nameOfGovernorate) {
    if (nameOfGovernorate == 'All' || nameOfGovernorate == 'all') {
      print('its all i have to change it to null');
      nameOfGovernorate = 'null';
    }
    this.nameOfGovernorate = nameOfGovernorate;
    print(
        'im in setSelectedGoveroratToBringLocationDetailByGoverorate and selectedhostIndex$selectedhostIndex and nameOfGovernorate is$nameOfGovernorate ');
    getAllLocationsData();
  }

  getAllLocationsData() async {
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await locationDetailData.postdata(selectedhostIndex, nameOfGovernorate);
    print("==========getLocationsData========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        AlllocationsList = response
            .map<AllLocationsModel>(
                (eventJson) => AllLocationsModel.fromJson(eventJson))
            .toList();
      } else {
        AlllocationsList.removeRange(0, AlllocationsList.length);
        print('am in getAllLocationsData in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  getListOfGovernorate() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await governorateData.getData();
    print("==========getListOfGovernorate========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List<String>) {
        governorateList.addAll(response);
        print('selectedhostIndex is$selectedhostIndex');
        print('selectedEventId is$selectedEventId');
        print('nameOfGovernorate is$nameOfGovernorate');
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    getListOfGovernorate();
    selectedhostIndex = Get.arguments?['selectedhostIndex'] ?? 0;
    selectedEventId = Get.arguments?['selectedEventId'] ?? 0;
    if (Get.arguments != null && Get.arguments.containsKey('selectedHost')) {
      selectedHostToDisplayInNextScr = Get.arguments['selectedHost'];
    }
    getAllLocationsData();
    super.onInit();
  }
}
