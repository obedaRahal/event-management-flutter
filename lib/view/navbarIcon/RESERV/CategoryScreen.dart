// ignore_for_file: file_names, prefer_const_constructors, avoid_print

import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/OrderRESERV/CategoryController.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/view/RESERVATION/ReservationLocationScreen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategorySupplementScreen extends StatelessWidget {
  const CategorySupplementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              surfaceTintColor: Colors.white,
              leading: IconButton(
                onPressed: () {
                  Get.back();
                },
                icon: Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.grey.shade500,
                  size: 20,
                ),
              ),
              title: Center(
                child: Text(
                  "Category        ".tr,
                  style: TextStyle(
                    color: AppColor.title,
                    fontSize: 24,
                    fontFamily: 'Poppins-SemiBold',
                  ),
                ),
              ),
            ),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Text(
                    "Select your favorite category...".tr,
                    style: TextStyle(fontSize: 18, color: AppColor.a),
                  ),
                ),
                Divider(
                  thickness: 7,
                  color: Colors.grey[200],
                ),
                Expanded(
                  child: GetBuilder<CategorySuppControllerImpl>(
                    init: CategorySuppControllerImpl(),
                    builder: (controller) => controller.statusRequest ==
                            StatusRequest.loading
                        ? Center(child: CircularProgressIndicator())
                        : Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20.0, vertical: 5),
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Text("Oriental Meals", style: TextStyle(fontSize: 18),),
                                  GridView.builder(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      crossAxisSpacing: 10,
                                      mainAxisSpacing: 10,
                                    ),
                                    itemCount: controller.ListOfFoodCat.length,
                                    itemBuilder: (context, index) {
                                      final foodItem =
                                          controller.ListOfFoodCat[index];
                                      return FoDrAccCard(
                                        title: foodItem.name ?? '',
                                        number: foodItem.number ?? 0,
                                        img: foodItem.logo!,
                                        colorOfNum: hexToColor(
                                            foodItem.color ?? '#FFFFFF'),
                                        onTap: () {
                                          Get.toNamed(
                                              AppRoutes.AddToSupplementScreen,
                                              arguments: {
                                                "itemType": controller.itemType,
                                                "categoryId": controller
                                                    .ListOfFoodCat[index].id,
                                                "location_id":
                                                    controller.location_id,
                                                    "orderId":controller.orderId
                                              });
                                          print(
                                              'location_id ${controller.location_id}');
                                          print(
                                              'orderId ${controller.orderId}');
                                          print(
                                              'itemType ${controller.itemType}');
                                          print(
                                              'categoryId ${controller.ListOfFoodCat[index].id}');
                                          //Get.toNamed(AppRoutes.FoodDrndAccessScreen,);
                                          // print('categoryfoodId ${foodItem.id}');
                                          // controller.TitleOfNextScreen =
                                          //     foodItem.name ?? 'title';
                                          // print(
                                          //     'title of categoryfoodId ${controller.TitleOfNextScreen}');
                                          // Get.toNamed(AppRoutes.FoodDrndAccessScreen,
                                          //     arguments: {
                                          //       'TitleOfTheCategoryPage':
                                          //           controller.TitleOfNextScreen,
                                          //       'categoryItemId': foodItem.id,
                                          //       'casesId': 1,
                                          //       'TypeOfItem': 'food'
                                          //     });
                                        },
                                        //colorOfNum: Colors.red,
                                      );
                                    },
                                  ),
                                  // Add other food categories here (Grills, Seafoods, etc.)
                                ],
                              ),
                            ),
                          ),
                  ),
                ),
              ],
            )));
  }
}
