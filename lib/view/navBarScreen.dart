// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors, file_names, avoid_print, deprecated_member_use

import 'package:event_management/controller/homeControllers/navBarController.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(NavBarControllerImpl());
    return GetBuilder<NavBarControllerImpl>(
        builder: (controller) => Scaffold(
            bottomNavigationBar: Container(
              height: 65,
              width: double.infinity,
              //padding: EdgeInsets.all(1),
              margin: EdgeInsets.only(bottom: 10, left: 10, right: 10, top: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(200),
                color: Color(0xfff2f2f2),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                child: GNav(
                  curve: Curves.bounceIn,
                  gap: 8,
                  backgroundColor: Color(0xfff2f2f2),
                  activeColor: Color(0xff624735),
                  padding: EdgeInsets.all(10),
                  onTabChange: (value) {
                    controller.changePage(value);
                    print('value of index of nav $value');
                  },
                  tabs: [
                    GButton(
                      icon: Icons.home_filled,
                      iconColor: Color(0xff9d897b),
                      text: 'Home'.tr,
                      iconSize: 32,
                    ),
                    GButton(
                      icon: Icons.store_outlined,
                      iconSize: 32,
                      iconColor: Color(0xff9d897b),
                      text: 'Reserv'.tr,
                    ),
                    GButton(
                      icon: FontAwesomeIcons.search,
                      iconColor: Color(0xff9d897b),
                      //FontAwesomeIcons.bellConcierge,
                      text: 'Search'.tr,
                    ),
                    // GButton(
                    //   icon: Icons.notifications_none_outlined,
                    //   iconSize: 32,
                    //   iconColor: Color(0xff9d897b),
                    //   text: 'notifications',
                    // ),
                    GButton(
                      icon: Icons.settings,
                      iconSize: 32,
                      iconColor: Color(0xff9d897b),
                      text: 'settings'.tr,
                    ),
                  ],
                ),
              ),
            ),
            body: controller.listPage.elementAt(controller.currentPage)
            // Center(
            //   child: Text('aaaaaaaaaaaaad'),
            // ),
            ));
  }
}
