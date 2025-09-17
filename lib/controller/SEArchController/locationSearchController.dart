
import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/services/searchDATA/locationData.dart';
import 'package:event_management/services/service.dart';
 import 'package:get/get.dart';


abstract class LocationSearchController extends GetxController {
  addToFavorite();
  searchInLocation(String? value);
}

class LocationSearchControllerImp extends LocationSearchController {
  String type = 'location';
  List locationInfo = [];
  MyServices myServices = Get.find();
  late StatusRequest statusRequest;
  SearchLocationData searchLocationData = SearchLocationData(Get.find());
  @override
  addToFavorite() {
    // TODO: implement addToFavorite
    throw UnimplementedError();
  }

  @override
  getData() {
   }

  @override
  searchInLocation(value) async {
    print('get_location_data');
    print(value);
    print(type);
    statusRequest = StatusRequest.loading;
    var response = await searchLocationData.getSearchLocationData(type, value);
    print('controller after response');
    statusRequest = handlingData(response);
    print(statusRequest);
    if (StatusRequest.success == statusRequest) {
      if (response is List) {
        if (locationInfo.isNotEmpty) {
          locationInfo.clear();
          locationInfo.addAll(response);
          print(locationInfo);
        }
        print(response);
        locationInfo.addAll(response);
        print('iam in food search controller ${locationInfo}');
      } else {
        locationInfo.clear();
        //showCustomDialogWarning(response['error']);
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    locationInfo;
    print(Type);
    super.onInit();
  }
}
