
// ignore_for_file: prefer_const_constructors

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/SEArchController/AccessorySearchController.dart';
import 'package:event_management/controller/SEArchController/drinkSearchController.dart';
import 'package:event_management/controller/SEArchController/foodSearchController.dart';
import 'package:event_management/controller/SEArchController/locationSearchController.dart';
import 'package:event_management/controller/SEArchController/mainSearchController.dart';
import 'package:event_management/widgets/searchWidget/textFeildSearch.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddSearch extends StatelessWidget {
  const AddSearch({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    MainSearchControllerImp pageController = Get.put(MainSearchControllerImp());
    FoodSearchControllerImp controller = Get.put(FoodSearchControllerImp());
    DrinkSearchControllerImp drinkController =
        Get.put(DrinkSearchControllerImp());
    AccessorySearchControllerImp accessoryController =
        Get.put(AccessorySearchControllerImp());
    LocationSearchControllerImp locationController =
        Get.put(LocationSearchControllerImp());

    return Container(
      color: AppColor.white,
      child: Center(
        child: Column(
          children: [
            const SizedBox(
              height: 10,
            ),
            Center(
              child:  Text(
                "${"Search".tr}".tr,
                style: TextStyle(
                    color: AppColor.mainTextProfile,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 11),
              child: Row(
                children: [
                  //--------------------------search-----------------------------
                  Container(
                    color: AppColor.searchPar,
                    width: 300,
                    child: TextFiledSearch(
                      changingValue: (value) {
                        if (pageController.page == 'food') {
                          controller.getFoodSearchData(value!);
                        } else if (pageController.page == 'drink') {
                          drinkController.getDrinkData(value);
                        } else if (pageController.page == 'accessory') {
                          accessoryController.getData(value);
                        } else if (pageController.page == 'location') {
                          locationController.searchInLocation(value);
                        }
                        print(value);
                      },
                    ),
                  ),
                  //-------------------------------------------------------------
                  const SizedBox(
                    width: 10,
                  ),
                   Text(
                    'Cancel'.tr,
                    style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColor.searchCancel),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 25,
            ),
            GetBuilder<MainSearchControllerImp>(
              builder: (controller) => SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ...List.generate(
                      SearchModelList.length,
                      (index) => GestureDetector(
                        onTap: () {
                          controller.onChange(index);
                          pageController.pageController.animateToPage(
                            index,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Text(
                                '${SearchModelList[index].type}',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: controller.currentPageSearch == index
                                        ? 20
                                        : 18,
                                    color: controller.currentPageSearch == index
                                        ? AppColor.searchHistory
                                        : AppColor.searchRowButten),
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              Container(
                                width: 35,
                                height: 3,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: controller.currentPageSearch == index
                                        ? AppColor.searchHistory
                                        : AppColor.white),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}





List<SearchModel> SearchModelList = [
  SearchModel(type: 'History'.tr, color: AppColor.searchRowButten),
  SearchModel(type: 'Food'.tr, color: AppColor.searchRowButten),
  SearchModel(type: 'Drink'.tr, color: AppColor.searchRowButten),
  SearchModel(type: 'Accessory'.tr, color: AppColor.searchRowButten),
  SearchModel(type: 'Location'.tr, color: AppColor.searchRowButten),
];


class SearchModel {
  final String? type;
  final Color? color;
  SearchModel({this.color, this.type});
}