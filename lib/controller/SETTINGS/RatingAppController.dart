// ignore_for_file: override_on_non_overriding_member

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/model/forSETTINGS/UserRatingModel.dart';
import 'package:event_management/services/SETTINGS/RatingData.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class RatingAppController extends GetxController {}

class RatingAppControllerImpl extends RatingAppController {
  late StatusRequest statusRequest = StatusRequest.none;

  double ratingUser = 0;
  
  bool OFF=false;

  void updateUserRate(double newRate) {
    ratingUser = newRate;

    update();
  }

  RatingData ratingData = RatingData(Get.find());
  UserRatingModel? userRatingModel;
  @override
  getRating() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await ratingData.getRatingData();
    print("==========getRating============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response is! List) {
        if (response['rate'] is double) {
          updateUserRate(response['rate']);
        } else if (response['rate'] is int) {
          //ratingUser = response['rate'];
        }
        if(response['rate']==0)
        {OFF==false;}
        else if(response['rate']!=0)
        {OFF==true;}
        print(response['rate']);
        print(OFF);
        // Parse the response data into the model
        userRatingModel = UserRatingModel.fromJson(response);
        //ratingUser=userRatingModel.rate;
        print(userRatingModel);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  upDateRate(double rate) async {
    statusRequest = StatusRequest.loading;
    update();
    var response;
    response = await ratingData.updateRate(ratingUser);
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response != null &&
          (response["status_code"] == 200 || response["status_code"] == 201)) {
        //print('Comment and rate submitted successfully');
        getRating();
        ratingUser = rate;
        OFF=true;
        Get.snackbar(
          'Success',
          response["message"],
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
      } else {
        Get.snackbar(
          'Failure',
          response != null
              ? response["error"]
              : 'Failed to submit comment and rate..Can\'t be empty',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );

        
        statusRequest = StatusRequest.failure;
      }
    }

    update();
  }

  DellFeed(int rateId) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await ratingData.deleteRate(rateId);
    print("==========DellFeed=======rateId$rateId=====$response Controller  ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response is! List) {
        getRating();
        ratingUser=0;
        OFF!=OFF;
        Get.snackbar(
          'Success',
          response["message"],
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );

        print(response["message"]);
      } else {
        // Get.snackbar(
        //   'Failure',
        //   response != null
        //       ? response["error"]
        //       : 'Failed to submit comment and rate..Can\'t be empty',
        //   backgroundColor: Colors.red,
        //   colorText: Colors.white,
        //   snackPosition: SnackPosition.BOTTOM,
        // );

        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    getRating();
    super.onInit();
    // If you're fetching data asynchronously, ensure you're handling possible nulls
  }
}
