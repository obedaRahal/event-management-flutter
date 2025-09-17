
import 'package:event_management/controller/SEArchController/mainSearchController.dart';
import 'package:event_management/view/SEARCH/accessory_search.dart';
import 'package:event_management/view/SEARCH/add_search.dart';
import 'package:event_management/view/SEARCH/drink_search.dart';
import 'package:event_management/view/SEARCH/food_search.dart';
import 'package:event_management/view/SEARCH/history_search.dart';
import 'package:event_management/view/SEARCH/location_search.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainSearch extends StatelessWidget {
  const MainSearch({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    MainSearchControllerImp controller = Get.put(MainSearchControllerImp());
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[300],
        body: ListView(
          children: [
            //---------------------------SEARCH WITH BUTTEN ---------------------
             AddSearch(),
            //-------------------------------------------------------------------
            const SizedBox(
              height: 5,
            ),
            SizedBox(
              width: double.infinity,
              height: 525,
              child: PageView(
                controller: controller.pageController,
                onPageChanged: (value) {
                  controller.onChange(value);
                  print(value);
                },
                children: const [
                  //------------------------------history----------------
                  SearchHistory(),
                  //---------------------------food--------------------
                  FoodSearch(),
                  //----------------------------drink-------------------
                  DrinkSearch(),
                  //---------------------------accessory---------------
                  AccessorySearch(),
                  //-------------------------location-------------------
                  LocationSearch(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
