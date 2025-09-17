
import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/services/searchDATA/historyData.dart';
import 'package:event_management/services/service.dart';
 import 'package:get/get.dart';

abstract class HistorySearchController extends GetxController {
  getHistoryData();
  removeData(int index, int index2);
  removeAllDataHistory();
}

class HistorySearchControllerImp extends HistorySearchController {
  StatusRequest statusRequest = StatusRequest.none;
  MyServices myServices = Get.find();
  HistoryData historyData = HistoryData(Get.find());
  List history = [];
  @override
  getHistoryData() async {
    statusRequest = StatusRequest.loading;
    print("favorite controller 11111 ");
    var response = await historyData.getHistoryData();
    print("after request");
    statusRequest = handlingData(response);
    print(statusRequest);
    print('11111111111111111111111111');
    if (StatusRequest.success == statusRequest) {
      print('done');
      if (response is List) {
        history.addAll(response);
        print(history);
      } else {
        print("im in else in favorite contttt");
        //print(response.body);
        //showCustomDialogWarning(response['massage']);
        statusRequest == StatusRequest.failure;
      }
    } else {
      statusRequest == StatusRequest.failure;
    }
    update();
  }

  @override
  removeData(index, index2) async {
    statusRequest = StatusRequest.loading;
    print("history DeleteById controller 11111 ");
    var response = await historyData.deleteHistoryDataById(index2);
    print("after request");
    statusRequest = handlingData(response);
    print(statusRequest);
    print('11111111111111111111111111');
    if (StatusRequest.success == statusRequest) {
      print('done');
      if (response['status_code'] == 200) {
        history.removeAt(index);
        print(history);
      } else {
        print("im in else in favorite contttt");
        statusRequest == StatusRequest.failure;
      }
    } else {
      statusRequest == StatusRequest.failure;
    }
    update();
    update();
  }

  @override
  removeAllDataHistory() async {
    statusRequest = StatusRequest.loading;
    print("history delete controller 11111 ");
    var response = await historyData.deleteHistoryData();
    print("after request");
    statusRequest = handlingData(response);
    print(statusRequest);
    print('11111111111111111111111111');
    if (StatusRequest.success == statusRequest) {
      print('done');
      if (response['status_code'] == 200) {
        history.clear();
        //showCustomDialogWarning(response['message']);
        print(history);
      } else {
        print("im in else in favorite contttt");
        statusRequest == StatusRequest.failure;
      }
    } else {
      statusRequest == StatusRequest.failure;
    }
    update();
  }

  @override
  void onInit() {
    getHistoryData();
    super.onInit();
  }
}
