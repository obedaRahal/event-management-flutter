
import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/services/searchDATA/accessoryData.dart';
import 'package:event_management/services/service.dart';
 import 'package:get/get.dart';

abstract class AccessorySearchController extends GetxController {
  getData(String? value);
}

class AccessorySearchControllerImp extends AccessorySearchController {
  String type = 'accessory';
  List accessoryData = [];
  MyServices myServices = Get.find();
  late StatusRequest statusRequest;
  SearchAccessoryData searchAccessoryData = SearchAccessoryData(Get.find());
  @override
  getData(value) async {
    print('get_accessory_data');
    print(value);
    print(type);
    statusRequest = StatusRequest.loading;
    var response =
        await searchAccessoryData.getSearchAccessoryData(type, value);
    print('controller after response');
    statusRequest = handlingData(response);
    print(statusRequest);
    if (StatusRequest.success == statusRequest) {
      if (response is List) {
        if (accessoryData.isNotEmpty) {
          accessoryData.clear();
          accessoryData.addAll(response);
          print(accessoryData);
        }
        print(response);
        accessoryData.addAll(response);
        print('iam in food search controller ${accessoryData}');
      } else {
        accessoryData.clear();
        //showCustomDialogWarning(response['massage']);
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    accessoryData;
    super.onInit();
  }
}
