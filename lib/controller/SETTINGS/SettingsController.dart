
import 'package:event_management/routes.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

abstract class SettingsController extends GetxController {
  notification();
  towFactorAuthentication();
  goToStatistic();
}

class SettingsControllerImp extends SettingsController {
  @override
  goToStatistic() {
    Get.toNamed(AppRoutes.statisticSettingsScreen);
  }

  bool Switch=true;

  @override
  notification() {
    // TODO: implement notification
    throw UnimplementedError();
  }

  @override
  towFactorAuthentication() {
    // TODO: implement towFactorAuthentication
    throw UnimplementedError();
  }
}