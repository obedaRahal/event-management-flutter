import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/services/SETTINGS/StatisticData.dart';
import 'package:get/get.dart';

abstract class StatisticsController extends GetxController {
  getDigitalData();
  getSchemeData();
  getUserCountData();
}

class StatisticsControllerImp extends StatisticsController {
  StatisticsData statisticsData = StatisticsData(Get.find());
  Map digital = {};
  Map userCount = {};
  Map scheme = {};
  late StatusRequest statusRequest;

  @override
  getDigitalData() async {
    print('getDigitalData');
    statusRequest = StatusRequest.loading;
    print(statusRequest);
    var response = await statisticsData.getStatisticsDigitalData();
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (1 == 1) {
        digital.addAll(response);
        print('degiteal dataaaaaaaaaaaaaaaaa${digital}');
      } else {
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }

  @override
  getSchemeData() async {
    print('get scheme Data');
    statusRequest = StatusRequest.loading;
    print(statusRequest);
    var response = await statisticsData.getStatisticsSchemeData();
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (1 == 1) {
        scheme.addAll(
          {
            'food': response['food'],
            'drink': response['drinks'],
            'accessories': response['accessories'],
            'total': response['total'],
          },
        );
        print(' ---------------------${scheme['drink']}');
        print('scheme schemeeeeeeeeeeeeeeeeeeeeeeeee${scheme}');
        print('degiteal dataaaaaaaaaaaaaaaaa${scheme}');
      } else {
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }

//-------------------------------------count data
  @override
  getUserCountData() async {
    print('get User CountData');
    statusRequest = StatusRequest.loading;
    print(statusRequest);
    var response = await statisticsData.getStatisticsUserCountData();
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (1 == 1) {
        print('111111111111111111111111111111111111111111111');
        // userCount.addAll({
        //   'confirmed_and_finished_reservations':{
        //     {
        //       'message': response['message'],
        //       'date': response['date'],
        //     }
        //   },'blocked_reservations':{
        //     {
        //       'message' : response['message'],
        //       'date' : response['date'],
        //     }
        //   },'user_logins':{
        //     {
        //       'message' : response['message'],
        //       'date' : response['date'],
        //     }
        //   },'blocked_comments':{
        //     {
        //       'message' : response['message'],
        //       'date' : response['date'],
        //     }
        //   }
        //});
        userCount.addAll({
          "confirmed_and_finished_reservations": {
            "message": response['confirmed_and_finished_reservations']['message'],
            "date": response['confirmed_and_finished_reservations']['date']
          },
          "blocked_reservations": {
            "message": response['blocked_reservations']['message'],
            "date": response['blocked_reservations']['date']
          },
          "user_logins": {
            "message": response['user_logins']['message'],
            "date": response['user_logins']['date']
          },
          "blocked_comments": {
            "message": response['user_logins']['message'],
            "date": response['user_logins']['date']
          }
        });
        print(userCount);
      } else {
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    // getUserCountData();

    getDigitalData();
    getSchemeData();
    getUserCountData();
  }
}
