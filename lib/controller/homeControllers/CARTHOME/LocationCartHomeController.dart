// ignore_for_file: avoid_print, non_constant_identifier_names, file_names

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/model/FORHOST/AlllocationsModel.dart';
import 'package:event_management/services/HostScreenData/AllLocationsData.dart';
import 'package:event_management/services/service.dart';
import 'package:get/get.dart';

abstract class LocationCartHomeController extends GetxController {}

class LocationCartHomeControllerImpl extends LocationCartHomeController {
  List<String> governorateList = [
    'all',
    'Damascus',
    'Homs',
    'Tartus',
    'Aleppo',
    'Suwayda',
    'Daraa',
    'Raqqa'
  ];
  MyServices myServices = Get.find();
  late StatusRequest statusRequest = StatusRequest.none;

  String nameOfGovernorate = 'null';

  AllLocationsData locationDetailData = AllLocationsData(Get.find());
  List<AllLocationsModel> AlllocationsList = [];

  void setSelectedGoveroratToBringLocationsByGoverorate(
      String nameOfGovernorate) {
    ///////////if mansour want it all i will change this one
    if (nameOfGovernorate == 'All' || nameOfGovernorate == 'all') {
      print('its all i have to change it to null');
      nameOfGovernorate = 'null';
    }
    this.nameOfGovernorate = nameOfGovernorate;
    print(
        'im in setSelectedGoveroratToBringLocationDetailByGoverorate and selectedhostIndex  selectedhostIndex and nameOfGovernorate is$nameOfGovernorate ');
    getAllLocationsData();
  }

  getAllLocationsData() async {
    statusRequest = StatusRequest.loading;
    update();
    var response =
        await locationDetailData.postOnlyGovernoratedata(nameOfGovernorate);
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
  void onInit() {
    getAllLocationsData();

    super.onInit();
  }
}
