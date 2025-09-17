// ignore_for_file: prefer_const_constructors

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/constatn/app_images.dart';
import 'package:event_management/controller/SETTINGS/SettingsController.dart';
import 'package:event_management/view/SettingsFolder/Currency_screen.dart';
import 'package:event_management/view/SettingsFolder/LanguageScreen.dart';
import 'package:event_management/view/SettingsFolder/PrivacyPolicyScreen.dart';
import 'package:event_management/view/SettingsFolder/StatisticScreen.dart';
import 'package:event_management/widgets/SETTINGS/RatingAppWidget.dart';
import 'package:event_management/widgets/SETTINGS/aboutUsWidget.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class Settings extends StatefulWidget {
  const Settings({Key? key}) : super(key: key);

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  SettingsControllerImp controller = Get.put(SettingsControllerImp());

  void showRatingApp() {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      context: context,
      builder: (_) {
        return ClipRRect(
            borderRadius: BorderRadius.circular(26), child: RatingAppWidget());
      },
    );
  }

  void showAboutUs() {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      context: context,
      builder: (_) {
        return ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: const AboutUsWidget());
      },
    );
  }
  // void showPrivacyPolicy() {
  //   showModalBottomSheet(
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.only(
  //         topLeft: Radius.circular(30),
  //         topRight: Radius.circular(30),
  //       ),
  //     ),
  //     context: context,
  //     builder: (_) {
  //       return ClipRRect(
  //           borderRadius: BorderRadius.circular(26),
  //           child: Container(child: Image.asset('assets/image/privacy.jpg'),));
  //     },
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    var darkModeValue = false;
    bool notifacationModeValue = true;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          children: [
            const SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                //onst SizedBox(width: 120),
                Text(
                  "Settings".tr,
                  style: TextStyle(
                      color: AppColor.mainTextProfile,
                      fontSize: 26,
                      //fontFamily: 'OleoScript',
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Container(
              height: 5,
              color: AppColor.settingsContainer,
            ),
            const SizedBox(
              height: 10,
            ),
            //-------------------GENERAL-------------------
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 18,
                ),
                Text(
                  'general'.tr,
                  style: TextStyle(
                      //fontWeight: FontWeight.bold,
                      fontSize: 28,
                      fontFamily: 'OleoScript',
                      color: AppColor.settingsTitel),
                ),
              ],
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 18,
                  ),
                  Text(
                    'settings that suit the user experience'.tr,
                    style: TextStyle(
                        //fontWeight: FontWeight.bold,
                        fontSize: 18,
                        fontFamily: 'OleoScript',
                        color: AppColor.settingsSupTitel),
                  ),
                ],
              ),
            ),

            Container(
              margin: const EdgeInsets.all(12),
              height: 120,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: AppColor.settingsContainer,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        margin: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Container(
                              width: 29,
                              height: 29,
                              child: Image.asset(AppImage.bell),
                            ),
                            const SizedBox(
                              width: 18,
                            ),
                            Text(
                              'Notification'.tr,
                              style: TextStyle(
                                color: AppColor.settingsText,
                                fontSize: 22,
                                fontFamily: 'OleoScript',
                                //fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),
                      ),
                      GetBuilder<SettingsControllerImp>(
                        builder: (controller) => Switch(
                          value: controller.Switch,
                          activeColor: Colors.green,
                          onChanged: (value) {
                            controller.Switch =
                                value; // Correctly update the switch value
                            controller
                                .update(); // Notify GetBuilder to rebuild the widget
                            print('switch ${controller.Switch}');
                            print('value $value');
                          },
                        ),
                      )
                    ],
                  ),
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            margin: const EdgeInsets.all(12),
                            child: Row(
                              children: [
                                Container(
                                  width: 29,
                                  height: 29,
                                  child: Icon(Icons.wb_sunny_outlined)
                                  
                                  //Image.asset(AppImage.bell),
                                ),
                                const SizedBox(
                                  width: 18,
                                ),
                                Text(
                                  'Dark mode'.tr,
                                  style: TextStyle(
                                    color: AppColor.settingsText,
                                    fontSize: 22,
                                    fontFamily: 'OleoScript',
                                    //fontWeight: FontWeight.bold
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GetBuilder<SettingsControllerImp>(
                            builder: (controller) => Switch(
                              value: false,
                              //controller.Switch,
                              activeColor: Colors.green,
                              onChanged: (value) {
                                controller.Switch =
                                    value; // Correctly update the switch value
                                controller
                                    .update(); // Notify GetBuilder to rebuild the widget
                                print('switch ${controller.Switch}');
                                print('value $value');
                              },
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            //-------------------------APPLICATION--------------------------
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 18,
                ),
                Text(
                  'Application'.tr,
                  style: TextStyle(
                      //fontWeight: FontWeight.bold,
                      fontFamily: 'OleoScript',
                      fontSize: 28,
                      color: AppColor.settingsTitel),
                ),
              ],
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 18,
                  ),
                  Text(
                    'settings that help the user within the application'.tr,
                    style: TextStyle(
                        //fontWeight: FontWeight.bold,
                        fontFamily: 'OleoScript',
                        fontSize: 18,
                        color: AppColor.settingsSupTitel),
                  ),
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.all(12),
              height: 170,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: AppColor.settingsContainer,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        margin: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Container(
                              width: 29,
                              height: 29,
                              child: Image.asset(AppImage.language),
                            ),
                            const SizedBox(
                              width: 18,
                            ),
                            Text(
                              'Language'.tr,
                              style: TextStyle(
                                color: AppColor.settingsText,
                                fontSize: 22,
                                fontFamily: 'OleoScript',
                                //fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),
                      ),
                      //-----------------------language---------------------
                      IconButton(
                        icon: const Icon(
                          Icons.navigate_next_outlined,
                          size: 30,
                          color: AppColor.grey,
                        ),
                        onPressed: () {
                          Get.bottomSheet(const LanguageScreen());
                        },
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        margin: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Container(
                              width: 29,
                              height: 29,
                              child: Image.asset(AppImage.moneyBillsSimple),
                            ),
                            const SizedBox(
                              width: 18,
                            ),
                            Text(
                              'Currency'.tr,
                              style: TextStyle(
                                color: AppColor.settingsText,
                                fontFamily: 'OleoScript',
                                fontSize: 22,
                                //fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),
                      ),
                      //--------------------------currency----------------------
                      IconButton(
                        icon: const Icon(
                          Icons.navigate_next_outlined,
                          size: 30,
                          color: AppColor.grey,
                        ),
                        onPressed: () {
                          Get.bottomSheet(const CurrencyScreen());
                        },
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        margin: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Container(
                              width: 29,
                              height: 29,
                              child: Image.asset(AppImage.dashboardMonitor),
                            ),
                            const SizedBox(
                              width: 18,
                            ),
                            Text(
                              'Statistics'.tr,
                              style: TextStyle(
                                color: AppColor.settingsText,
                                fontSize: 22,
                                fontFamily: 'OleoScript',
                                //fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),
                      ),
                      //-----------------------------------Statistics-----------------
                      IconButton(
                        icon: const Icon(
                          Icons.navigate_next_outlined,
                          size: 30,
                          color: AppColor.grey,
                        ),
                        onPressed: () {
                          //controller.goToStatistic();
                          Get.to(StatisticSettingsScreen());
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            //-------------------------privacy---------------------
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 18,
                ),
                Text(
                  'Privacy'.tr,
                  style: TextStyle(
                      //fontWeight: FontWeight.bold,
                      fontSize: 28,
                      fontFamily: 'OleoScript',
                      color: AppColor.settingsTitel),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 18,
                ),
                Text(
                  'settings to ensure user security'.tr,
                  style: TextStyle(
                      //fontWeight: FontWeight.bold,
                      fontFamily: 'OleoScript',
                      fontSize: 18,
                      color: AppColor.settingsSupTitel),
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.all(12),
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: AppColor.settingsContainer,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        margin: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Container(
                              width: 29,
                              height: 29,
                              child: Image.asset(AppImage.userKey),
                            ),
                            const SizedBox(
                              width: 18,
                            ),
                            Text(
                              'Tow-factor authentication'.tr,
                              style: TextStyle(
                                color: AppColor.settingsText,
                                fontSize: 22,
                                fontFamily: 'OleoScript',
                                //fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),
                      ),
                      //------------------------------Tow-factor authentication--------------
                      Switch(
                        value: darkModeValue = false,
                        onChanged: (value) {
                          darkModeValue = true;
                        },
                      )
                    ],
                  ),
                ],
              ),
            ),
            //------------------------------------------------------------
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 18,
                ),
                Text(
                  'Help Center'.tr,
                  style: TextStyle(
                      //fontWeight: FontWeight.bold,
                      fontSize: 28,
                      fontFamily: 'OleoScript',
                      color: AppColor.settingsTitel),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 18,
                ),
                Text(
                  'settings to provide assistance to the user'.tr,
                  style: TextStyle(
                      //fontWeight: FontWeight.bold,
                      fontFamily: 'OleoScript',
                      fontSize: 18,
                      color: AppColor.settingsSupTitel),
                ),
              ],
            ),
            Container(
              margin: const EdgeInsets.all(12),
              height: 180,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: AppColor.settingsContainer,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        margin: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Container(
                              width: 29,
                              height: 29,
                              child: Image.asset(AppImage.lifeRing),
                            ),
                            const SizedBox(
                              width: 18,
                            ),
                            Text(
                              'Privacy policy'.tr,
                              style: TextStyle(
                                color: AppColor.settingsText,
                                fontSize: 22,
                                fontFamily: 'OleoScript',
                                //fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),
                      ),
                      //-----------------------privacy policy---------------------
                      IconButton(
                        icon: const Icon(
                          Icons.navigate_next_outlined,
                          size: 30,
                          color: AppColor.grey,
                        ),
                        onPressed: () {
                          //showPrivacyPolicy();
                          Get.to(PrivacyPolicyScreen());
                        },
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        margin: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Container(
                              width: 29,
                              height: 29,
                              child: Image.asset(AppImage.interrogation),
                            ),
                            const SizedBox(
                              width: 18,
                            ),
                            Text(
                              'About us'.tr,
                              style: TextStyle(
                                color: AppColor.settingsText,
                                fontSize: 22,
                                fontFamily: 'OleoScript',
                                //fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),
                      ),
                      //--------------------------About us----------------------
                      IconButton(
                        icon: const Icon(
                          Icons.navigate_next_outlined,
                          size: 30,
                          color: AppColor.grey,
                        ),
                        onPressed: () {
                          showAboutUs();
                        },
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        margin: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Container(
                              width: 29,
                              height: 29,
                              child: Image.asset(AppImage.customerServises),
                            ),
                            const SizedBox(
                              width: 18,
                            ),
                            Text(
                              'Rating the app'.tr,
                              style: TextStyle(
                                color: AppColor.settingsText,
                                fontSize: 22,
                                fontFamily: 'OleoScript',
                                //fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),
                      ),
                      //-----------------------------------contact us-----------------
                      IconButton(
                        icon: const Icon(
                          Icons.navigate_next_outlined,
                          size: 30,
                          color: AppColor.grey,
                        ),
                        onPressed: () {
                          showRatingApp();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
