// ignore_for_file: prefer_const_constructors_in_immutables, prefer_const_constructors

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/PROFILECONTROLLER/Profile_Controller.dart';
import 'package:event_management/view/PROFILE/Favorite_screen.dart';
import 'package:event_management/view/PROFILE/General_data.dart';
import 'package:event_management/view/PROFILE/Privace_Data.dart';
import 'package:event_management/view/PROFILE/User_information.dart';
import 'package:event_management/view/PROFILE/WalletScreen.dart';
import 'package:event_management/widgets/PRofile/main_category_buttom.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Get.put(OnboardingControllerImp());
    ProfileControllerImp controller = Get.put(ProfileControllerImp());
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[200],
        body: ListView(
          children: [
            UserInformationProfile(),
            const SizedBox(
              height: 6,
            ),
            const MainProfileButtenCategories(),
            const SizedBox(
              height: 6,
            ),
            SizedBox(
              width: double.infinity,
              //height: 400,
              height: 490,
              child: PageView(
                controller: controller.pageController,
                onPageChanged: (value) {
                  controller.onChange(value);
                },
                children: [
                  GeneralData(),
                  PrivacyData(),
                  FavoriteScreen(),
                  //Container(color: AppColor.white)
                  WalletScreen()
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
