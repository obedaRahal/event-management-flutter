import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/constatn/app_images.dart';
import 'package:event_management/controller/SEArchController/locationSearchController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LocationSearch extends StatelessWidget {
  const LocationSearch({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(LocationSearchControllerImp());
    return Container(
      height: 500,
      color: AppColor.white,
      child: GetBuilder<LocationSearchControllerImp>(
        builder: (controller) => ListView.builder(
          itemCount: controller.locationInfo.length,
          itemBuilder: (context, index) => Container(
            height: 170,
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: AppColor.black, width: 1),
              ),
            ),
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name
                      Text(
                        controller.locationInfo[index]['name'],
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'OleoScript',
                          color: AppColor.searchHistory,
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Location
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 20,
                            color: AppColor.searchRowButten,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            controller.locationInfo[index]['governorate'],
                            style: const TextStyle(
                              fontSize: 18,
                              fontFamily: 'OleoScript',
                              color: AppColor.searchRowButten,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // Open Time
                      Row(
                        children: [
                          const Icon(
                            Icons.alarm_on,
                            size: 20,
                            color: AppColor.searchRowButten,
                          ),
                          const SizedBox(width: 5),
                           Text(
                            'Open time :'.tr,
                            style: TextStyle(
                              fontSize: 15,
                              fontFamily: 'OleoScript',
                              color: AppColor.searchRowButten,
                            ),
                          ),
                          Text(
                            '${controller.locationInfo[index]['open_time']}',
                            style: const TextStyle(
                              fontSize: 15,
                              fontFamily: 'OleoScript',
                              color: AppColor.openTime,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      // Closed Time
                      Row(
                        children: [
                          const Icon(
                            Icons.alarm_off,
                            size: 20,
                            color: AppColor.searchRowButten,
                          ),
                          const SizedBox(width: 5),
                           Text(
                            'Closed time :'.tr,
                            style: TextStyle(
                              fontSize: 15,
                              fontFamily: 'OleoScript',
                              color: AppColor.searchRowButten,
                            ),
                          ),
                          Text(
                            '${controller.locationInfo[index]['close_time']}',
                            style: const TextStyle(
                              fontSize: 15,
                              fontFamily: 'OleoScript',
                              color: AppColor.closedTime,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 1,
                  child: Container(
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      //color: AppColor.purbel,
                    ),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            controller.locationInfo[index]['picture'],
                            fit: BoxFit.fill,
                          ),
                        ),
                        // Positioned(
                        //   right: 5,
                        //   top: 5,
                        //   child: InkWell(
                        //     onTap: () {
                        //       // Add your favorite logic here
                        //     },
                        //     child: CircleAvatar(
                        //       radius: 10,
                        //       backgroundColor: AppColor.white,
                        //       child: Padding(
                        //         padding: const EdgeInsets.all(3.0),
                        //         child: Image.asset(AppImage.heart),
                        //       ),
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
