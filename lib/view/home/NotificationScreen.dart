// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, non_constant_identifier_names, must_be_immutable

import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/controller/homeControllers/NotificationController.dart';
import 'package:event_management/model/ForHOME/NotificationModel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationScreen extends StatelessWidget {
   NotificationScreen({super.key});
  NotificationsControllerImpl controller=Get.put(NotificationsControllerImpl());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.grey.shade500,
                    size: 20,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                const Spacer(),
                Text(
                  'Notifications'.tr,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff4a4b5e),
                  ),
                ),
                const Spacer(flex: 2),
              ],
            ),
            //const SizedBox(height: 16),

            Divider(),
            GetBuilder<NotificationsControllerImpl>(
              //id: 'CartList',
              builder: (controller) {
                if (controller.statusRequest == StatusRequest.loading) {
                  return Center(child: CircularProgressIndicator());
                } else if (controller.statusRequest == StatusRequest.success) {
                  return ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: controller.notificationList.length,
                    itemBuilder: (context, index) {
                      return BuildNotification(
                          controller.notificationList[index], index);
                    },
                  );
                } 
                else {
                  return Center(child: Text('You have no notifications to show!'.tr));
                }
              },
            ),
            // Padding(
            //   padding: const EdgeInsets.all(10.0),
            //   child: Container(
            //     height: 100,
            //     width: double.infinity,
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(20),
            //       color: Colors.grey[200],
            //     ),
            //     child: Row(
            //       children: [
            //         Padding(
            //           padding: const EdgeInsets.all(8.0),
            //           child: Image.asset(
            //             'assets/image/profile.png',
            //             height: 80,
            //             width: 80,
            //           ),
            //         ),
            //         Column(
            //           crossAxisAlignment: CrossAxisAlignment.start,
            //           mainAxisAlignment: MainAxisAlignment.center,
            //           children: [
            //             Text(
            //               'Title',
            //               style: TextStyle(
            //                   fontSize: 22,
            //                   fontWeight: FontWeight.bold,
            //                   color: Color(0xff4a4b5e),
            //                   fontFamily: 'OleoScript'),
            //             ),
            //             Text(
            //               'xvbxbbxvbxcvvcv',
            //               style: TextStyle(
            //                   fontSize: 16,
            //                   //fontWeight: FontWeight.bold,
            //                   color: Colors.grey,
            //                   fontFamily: 'OleoScript'),
            //             ),
            //             Row(
            //               children: [
            //                 //Spacer(),
            //                 SizedBox(
            //                   width: 200,
            //                 ),
            //                 Text(
            //                   '2 seconds ago',
            //                   style: TextStyle(
            //                     fontSize: 16,
            //                     color: Colors.green,
            //                     fontFamily: 'OleoScript',
            //                   ),
            //                 ),
            //               ],
            //             ),
            //           ],
            //         )
            //       ],
            //     ),
            //   ),
            // )
          ],
        ),
      ),
    );
  }

  Widget BuildNotification(NotificationModel item, int index) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Container(
        height: 100,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.grey[200],
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.network(
                item.adminPicture ?? 'assets/image/default_profile.png',
                height: 80,
                width: 80,
              ),
            ),
            Expanded(
              // Wrap Column in Expanded
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    item.title ?? 'No Title',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff4a4b5e),
                      fontFamily: 'OleoScript',
                    ),
                  ),
                  Text(
                    item.message ?? 'No message available',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontFamily: 'OleoScript',
                    ),
                  ),
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.end, // Align time to the right
                    children: [
                      Text(
                        item.time ?? 'Unknown time',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.green,
                          fontFamily: 'OleoScript',
                        ),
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
