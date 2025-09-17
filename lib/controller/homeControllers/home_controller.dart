// ignore_for_file: unused_import, avoid_print, prefer_const_constructors

import 'dart:ui';

import 'package:carousel_slider/carousel_options.dart';
import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/model/ForHOME/HomeEventsModel.dart';
import 'package:event_management/model/ForHOME/HomeHostsModel.dart';
import 'package:event_management/model/ForHOME/MostBookedModel.dart';
import 'package:event_management/model/ForHOME/countforhomeModel.dart';
import 'package:event_management/services/homeData/MoostBookData.dart';
import 'package:event_management/services/homeData/countData.dart';
import 'package:event_management/services/homeData/eventsData.dart';
import 'package:event_management/services/homeData/hostsData.dart';
import 'package:event_management/services/service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class HomeController extends GetxController {
  getCountData();
  getEventsData();
  getHostsData();
}

class HomeControllerImp extends HomeController {
  MyServices myServices = Get.find();
  late StatusRequest statusRequest = StatusRequest.none;
  double ratingUser = 0;

  CountData countData = CountData(Get.find());
  CountForHomeModel? countModel;

  EventsData eventsData = EventsData(Get.find());
  List<HomeEventsModel> eventsList = [];

  HostsData hostData = HostsData(Get.find());
  List<HomeHostsModel> hostsList = [];

  int? selectedEventId = 1;
  void setSelectedEventIdToBringHost(int id) {
    selectedEventId = id;
    getHostsData();
  }

  int? selectedHostId = 0;
  void setSelectedostId(int id) {
    selectedHostId = id;
    print('im in  void setSelectedostId(int id)');
  }

  @override
  getCountData() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await countData.getData();
    print("==========getCountData============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status_code'] == 200) {
        countModel = CountForHomeModel.fromJson(response);
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  int notificationsNum = 0;
  ///////////the number of nutification
  getNumOfNotification() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await countData.GetNumOfNotification();
    print("==========GetNumOfNotification============ Controller $response ");
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response['status_code'] == 200) {
        notificationsNum = response['count'];
      } else {
        statusRequest = StatusRequest.failure;
        print('im at home contr notificationnnn');
      }
    }
    update();
  }

  @override
  getEventsData() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await eventsData.getData();
    print("==========getEventsData========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        eventsList = response
            .map<HomeEventsModel>(
                (eventJson) => HomeEventsModel.fromJson(eventJson))
            .toList();
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  getHostsData() async {
    if (selectedEventId == null) {
      print("No event ID selected");
      return;
    }
    statusRequest = StatusRequest.loading;

    update();
    print(" status req    $statusRequest");
    var response = await hostData.getData(selectedEventId!);
    print("==========getHostsData========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        hostsList = response
            .map<HomeHostsModel>(
                (eventJson) => HomeHostsModel.fromJson(eventJson))
            .toList();
      } else {
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  MostBookedModel? mostBookedModel;
  MoostBookData moostBookData = MoostBookData(Get.find());
  List<MostBookedModel> mostBookedList = [];
  getMostBook() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await moostBookData.getData();
    print("==========getMostBook========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        print(statusRequest);
        mostBookedList = response
            .map<MostBookedModel>(
                (eventJson) => MostBookedModel.fromJson(eventJson))
            .toList();
      } else {
        mostBookedList.clear();
        print('am in getLitOfMyCart in else+$response');
        statusRequest = StatusRequest.failure;
      }
    } else {
      mostBookedList.clear();
    }
    update();
  }

  int currentIndex = 0;

  void onPageChanged(int index, CarouselPageChangedReason reason) {
    currentIndex = index;
    update(['carousel']);
  }

  Widget buildIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(mostBookedList.length, (index) {
        return Container(
          width: 8.0,
          height: 8.0,
          margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 2.0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: currentIndex == index ? AppColor.b : Colors.black12,
          ),
        );
      }),
    );
  }

  @override
  void onInit() {
    getMostBook();

    getCountData();
    getEventsData();
    getHostsData();

    getNumOfNotification();
    super.onInit();
  }
}
