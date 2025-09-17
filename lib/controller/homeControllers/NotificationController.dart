import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/model/ForHOME/NotificationModel.dart';
import 'package:event_management/services/homeData/NotificationData.dart';
import 'package:get/get.dart';

abstract class NotificationsController extends GetxController {}

class NotificationsControllerImpl extends NotificationsController {
  List<NotificationModel> notificationList = [];
  NotificationModel? notificationModel;
  late StatusRequest statusRequest = StatusRequest.none;
  NotificationData notificationData = NotificationData(Get.find());

  getNotifications() async {
    statusRequest = StatusRequest.loading;
    update(); // Notify the builder to show loading state
    var response = await notificationData.getListNotification();
    print("==========getNotifications========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        print(statusRequest);
        // TotalPrice = response['total_price'];
        // TotalItems = response['total_Items'];
        notificationList = response
            .map<NotificationModel>(
                (eventJson) => NotificationModel.fromJson(eventJson))
            .toList();
      } else {
        notificationList.clear();
        print('am in getNotifications in else+$response');
        statusRequest = StatusRequest.failure;
      }
    } else {
      notificationList.clear();
    }
    update();
  }

  @override
  void onInit() {
    getNotifications();
    super.onInit();
  }
}
