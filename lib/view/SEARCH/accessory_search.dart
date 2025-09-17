// ignore_for_file: prefer_const_constructors

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/constatn/app_images.dart';
import 'package:event_management/controller/SEArchController/AccessorySearchController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AccessorySearch extends StatelessWidget {
  const AccessorySearch({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(AccessorySearchControllerImp());
    return Container(
      height: 500,
      color: AppColor.white,
      child: GetBuilder<AccessorySearchControllerImp>(
        builder: (controller) => ListView.builder(
          itemCount: controller.accessoryData.length,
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
                      //------------------------------------------------name------------
                      Text(
                        controller.accessoryData[index]['name'],
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'OleoScript',
                          color: AppColor.searchHistory,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: 220,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.list_alt_sharp,
                              size: 20,
                              color: AppColor.searchRowButten,
                            ),
                            const SizedBox(width: 5),
                            //------------------------------------------details
                            Expanded(
                              child: Text(
                                controller.accessoryData[index]['description'],
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontFamily: 'OleoScript',
                                  color: AppColor.searchRowButten,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Icon(
                            Icons.price_change_outlined,
                            size: 20,
                            color: AppColor.searchRowButten,
                          ),
                          const SizedBox(width: 5),
                          //-------------------------price
                           Text(
                            'Price : '.tr,
                            style: TextStyle(
                              fontSize: 15,
                              fontFamily: 'OleoScript',
                              color: AppColor.searchRowButten,
                            ),
                          ),
                          Text(
                            '${controller.accessoryData[index]['price']}',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'OleoScript',
                              color: AppColor.openTime,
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
                      color: Colors.grey,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        controller.accessoryData[index]['picture'],
                        fit: BoxFit.cover,
                      ),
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
