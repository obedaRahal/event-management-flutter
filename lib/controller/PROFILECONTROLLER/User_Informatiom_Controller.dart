import 'package:event_management/services/service.dart';
import 'package:get/get.dart';

class UserInformation extends GetxController {
  String? userName;
  MyServices myServices = Get.find();

  @override
  void onInit() {
    userName = myServices.sharedPreferences.getString("name");
    super.onInit();
  }
}
