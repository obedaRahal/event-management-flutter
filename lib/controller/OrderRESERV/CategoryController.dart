// ignore_for_file: file_names, non_constant_identifier_names, avoid_print, unused_import

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/controller/OrderRESERV/DetailOFOrderResController.dart';
import 'package:event_management/controller/OrderRESERV/OrderReservationController.dart';
import 'package:event_management/model/RESERVATION/StepsOfFoDrAccModel.dart';
import 'package:event_management/services/OrderRES/MINE/CATEGORY/GetCategoryData.dart';
import 'package:event_management/services/service.dart';
import 'package:get/get.dart';

abstract class CategorySuppController extends GetxController {}

class CategorySuppControllerImpl extends CategorySuppController {
  MyServices myServices = Get.find();
  late StatusRequest statusRequest = StatusRequest.none;

  late int location_id;
  late int orderId;

  ///event id
  late String itemType;

  ///event id

  List<StepsOfFoDrAccModel> listOfCategory = [
    StepsOfFoDrAccModel(
      id: 1,
      name: "Category 1",
      logo:
          "https://cdn3.vectorstock.com/i/1000x1000/86/62/sea-food-line-icon-fish-and-shrimp-seafood-sign-vector-34648662.jpg",
      number: 100,
      color: "#FF0000",
    ),
    StepsOfFoDrAccModel(
      id: 2,
      name: "Category 2",
      logo:
          "https://cdn3.vectorstock.com/i/1000x1000/86/62/sea-food-line-icon-fish-and-shrimp-seafood-sign-vector-34648662.jpg",
      number: 200,
      color: "#00FF00",
    ),
    StepsOfFoDrAccModel(
      id: 3,
      name: "Category 3",
      logo:
          "https://cdn3.vectorstock.com/i/1000x1000/86/62/sea-food-line-icon-fish-and-shrimp-seafood-sign-vector-34648662.jpg",
      number: 300,
      color: "#0000FF",
    ),
    StepsOfFoDrAccModel(
      id: 1,
      name: "Category 1",
      logo:
          "https://cdn3.vectorstock.com/i/1000x1000/86/62/sea-food-line-icon-fish-and-shrimp-seafood-sign-vector-34648662.jpg",
      number: 100,
      color: "#FF0000",
    ),
    StepsOfFoDrAccModel(
      id: 2,
      name: "Category 2",
      logo:
          "https://cdn3.vectorstock.com/i/1000x1000/86/62/sea-food-line-icon-fish-and-shrimp-seafood-sign-vector-34648662.jpg",
      number: 200,
      color: "#00FF00",
    ),
    StepsOfFoDrAccModel(
      id: 3,
      name: "Category 3",
      logo:
          "https://cdn3.vectorstock.com/i/1000x1000/86/62/sea-food-line-icon-fish-and-shrimp-seafood-sign-vector-34648662.jpg",
      number: 300,
      color: "#0000FF",
    ),
    StepsOfFoDrAccModel(
      id: 1,
      name: "Category 1",
      logo:
          "https://cdn3.vectorstock.com/i/1000x1000/86/62/sea-food-line-icon-fish-and-shrimp-seafood-sign-vector-34648662.jpg",
      number: 100,
      color: "#FF0000",
    ),
    StepsOfFoDrAccModel(
      id: 2,
      name: "Category 2",
      logo:
          "https://cdn3.vectorstock.com/i/1000x1000/86/62/sea-food-line-icon-fish-and-shrimp-seafood-sign-vector-34648662.jpg",
      number: 200,
      color: "#00FF00",
    ),
    StepsOfFoDrAccModel(
      id: 3,
      name: "Category 3",
      logo:
          "https://cdn3.vectorstock.com/i/1000x1000/86/62/sea-food-line-icon-fish-and-shrimp-seafood-sign-vector-34648662.jpg",
      number: 300,
      color: "#0000FF",
    ),
  ];

  GetCategoryData categoryData = GetCategoryData(Get.find());
  List<StepsOfFoDrAccModel> ListOfFoodCat = [];
  getFoodCategory() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await categoryData.getFoodCategory(orderId);
    print("==========getFoodCategory========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        ListOfFoodCat = response
            .map<StepsOfFoDrAccModel>(
                (eventJson) => StepsOfFoDrAccModel.fromJson(eventJson))
            .toList();
      } else {
        ListOfFoodCat.clear();
        print('am in getCommentAccordingStar in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  getDrinkCategory() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await categoryData.getDrinkCategory(orderId);
    print("==========getDrinkCategory========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        ListOfFoodCat = response
            .map<StepsOfFoDrAccModel>(
                (eventJson) => StepsOfFoDrAccModel.fromJson(eventJson))
            .toList();
      } else {
        ListOfFoodCat.clear();
        print('am in getCommentAccordingStar in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  getAccessoryCategory() async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await categoryData.getAccessoryCategory(orderId);
    print("==========getAccessoryCategory========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response is List) {
        ListOfFoodCat = response
            .map<StepsOfFoDrAccModel>(
                (eventJson) => StepsOfFoDrAccModel.fromJson(eventJson))
            .toList();
      } else {
        ListOfFoodCat.clear();
        print('am in getCommentAccordingStar in else+$response');
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    location_id = Get.arguments['location_id'];
    orderId = Get.arguments['orderId'];
    itemType = Get.arguments['itemType'];

    if (itemType == 'food') {
      getFoodCategory();
    } else if (itemType == 'drink') {
      getDrinkCategory();
    } else if (itemType == 'accessory') {
      getAccessoryCategory();
    }

    super.onInit();
  }
}
