// ignore_for_file: prefer_const_constructors, sized_box_for_whitespace

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/constatn/app_images.dart';
import 'package:event_management/controller/PROFILECONTROLLER/Favorite_Controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(FavoriteControllerImp());
    return Container(
      width: double.infinity,
      color: AppColor.white,
      height: 600,
      child: Padding(
        padding: const EdgeInsets.only(top: 8.0, left: 8.0, right: 8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  "Favorite Data".tr,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      fontFamily: 'OleoScript',
                      color: AppColor.profileText),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                    //width: double.infinity,
                    width: 358,
                    height: 450,
                    color: AppColor.white,
                    child: GetBuilder<FavoriteControllerImp>(
                      builder: (controller) => ListView.builder(
                          itemCount: controller.favorite.length,
                          itemBuilder: (context, index) => Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                child: Container(
                                  //width: double.infinity,
                                  height: 145,
          
                                  decoration: BoxDecoration(
                                      color: Colors.grey[200],
                                      //borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: Colors.black26)),
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      // mainAxisAlignment:
                                      //     MainAxisAlignment.spaceBetween,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(10.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 4),
                                                child: Container(
                                                  width: 190,
                                                  child: Text(
                                                    "${controller.favorite[index]['name']}",
                                                    // FavoriteModleList[index]
                                                    //     .resturantname!,
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontFamily: 'OleoScript',
                                                        fontSize: 18),
                                                  ),
                                                ),
                                              ),
                                              if (controller.favorite[index]
                                                      ['governorate'] !=
                                                  null)
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                          horizontal: 4),
                                                  child: Text(
                                                    "${controller.favorite[index]['governorate']}",
                                                    // FavoriteModleList[index]
                                                    //     .resturantPlace!,
                                                    style: TextStyle(
                                                        //fontWeight: FontWeight.bold,
                                                        fontFamily: 'OleoScript',
                                                        fontSize: 16,
                                                        color: Color(0xff8f8f8f)),
                                                  ),
                                                ),
                                              if (controller.favorite[index]
                                                      ['governorate'] !=
                                                  null)
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(4.0),
                                                  child: Row(
                                                    children: [
                                                      const Text(
                                                        "Open time :",
                                                        style: TextStyle(
                                                            fontFamily:
                                                                'OleoScript',
                                                            fontSize: 16,
                                                            color: Color(
                                                                0xff8f8f8f)),
                                                      ),
                                                      Text(
                                                        "${controller.favorite[index]['open_time']}",
                                                        // FavoriteModleList[index]
                                                        //     .openTime!,
                                                        style: const TextStyle(
                                                            // fontWeight:
                                                            //     FontWeight.bold,
                                                            fontFamily:
                                                                'OleoScript',
                                                            fontSize: 16,
                                                            color: Colors.green),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              if (controller.favorite[index]
                                                      ['governorate'] !=
                                                  null)
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(4.0),
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        "Closed time :",
                                                        style: TextStyle(
                                                            // fontWeight:
                                                            //     FontWeight.bold,
                                                            fontFamily:
                                                                'OleoScript',
                                                            fontSize: 16,
                                                            color: Color(
                                                                0xff8f8f8f)),
                                                      ),
                                                      Text(
                                                        "${controller.favorite[index]['close_time']}",
                                                        // FavoriteModleList[index]
                                                        //     .closedTime!,
                                                        style: const TextStyle(
                                                            // fontWeight:
                                                            //     FontWeight.bold,
                                                            fontFamily:
                                                                'OleoScript',
                                                            fontSize: 16,
                                                            color: Colors.red),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              if (controller.favorite[index]
                                                      ['description'] !=
                                                  null)
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(4.0),
                                                  child: Container(
                                                    width: 200,
                                                    child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Expanded(
                                                          flex: 1,
                                                          child: Text(
                                                            "${"Description".tr} :${controller.favorite[index]['description']}",
                                                            style: TextStyle(
                                                                // fontWeight:
                                                                //     FontWeight.bold,
                                                                fontFamily:
                                                                    'OleoScript',
                                                                fontSize: 14,
                                                                color: Color(
                                                                    0xff8f8f8f)),
                                                          ),
                                                        ),
                                                        // Expanded(
                                                        //   flex: 1,
                                                        //   child: Text(
                                                        //     "${controller.favorite[index]['description']}",
                                                        //     // FavoriteModleList[index]
                                                        //     //     .closedTime!,
                                                        //     style: const TextStyle(
                                                        //         // fontWeight:
                                                        //         //     FontWeight.bold,
                                                        //         fontFamily:
                                                        //             'OleoScript',
                                                        //         fontSize: 16,
                                                        //         color:
                                                        //             Colors.green),
                                                        //   ),
                                                        // )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              if (controller.favorite[index]
                                                      ['price'] !=
                                                  null)
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(4.0),
                                                  child: Row(
                                                    children: [
                                                      Text(
                                                        "Price : ".tr,
                                                        style: TextStyle(
                                                            // fontWeight:
                                                            //     FontWeight.bold,
                                                            fontFamily:
                                                                'OleoScript',
                                                            fontSize: 14,
                                                            color: Color(
                                                                0xff8f8f8f)),
                                                      ),
                                                      Text(
                                                        "${controller.favorite[index]['price']}",
                                                        // FavoriteModleList[index]
                                                        //     .closedTime!,
                                                        style: const TextStyle(
                                                            // fontWeight:
                                                            //     FontWeight.bold,
                                                            fontFamily:
                                                                'OleoScript',
                                                            fontSize: 14,
                                                            color: Colors.green),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                        if (controller.favorite[index]
                                                ['picture'] !=
                                            null)
                                          Stack(
                                            children: [
                                              SizedBox(
                                                width: 130,
                                                height: 200,
                                                child: Image.network(
                                                  '${controller.favorite[index]['picture']}',
                                                  fit: BoxFit.fill,
                                                ),
                                                // child:
                                                //     Image.asset(AppImage.manWithTrumbet),
                                              ),
                                              Positioned(
                                                right: 15,
                                                top: 8,
                                                child: InkWell(
                                                  onTap: () {
                                                    print(controller
                                                        .favorite[index]['id']);
                                                    controller.removeItem(
                                                        index,
                                                        controller.favorite[index]
                                                            ['id'],
                                                        controller.favorite[index]
                                                            ['type']);
                                                  },
                                                  child: CircleAvatar(
                                                    radius: 12,
                                                    backgroundColor:
                                                        AppColor.white,
                                                    child: Padding(
                                                        padding:
                                                            const EdgeInsets.all(
                                                                3.0),
                                                        child: Icon(
                                                          Icons.favorite,
                                                          color: Colors.red,
                                                          size: 17,
                                                        )
                                                        // Image.asset(
                                                        //     AppImage.heart),
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        if (controller.favorite[index]['logo'] !=
                                            null)
                                          Stack(
                                            children: [
                                              Container(
                                                  width: 130,
                                                  height: 200,
                                                  child: Image.network(
                                                    '${controller.favorite[index]['logo']}',
                                                    fit: BoxFit.cover,
                                                  )),
                                              Positioned(
                                                right: 10,
                                                top: 8,
                                                child: InkWell(
                                                  onTap: () {
                                                    controller.removeItem(
                                                        index,
                                                        controller.favorite[index]
                                                            ['id'],
                                                        controller.favorite[index]
                                                            ['type']);
                                                  },
                                                  child: CircleAvatar(
                                                    radius: 10,
                                                    backgroundColor:
                                                        AppColor.white,
                                                    child: Padding(
                                                        padding:
                                                            const EdgeInsets.all(
                                                                3.0),
                                                        child: Icon(
                                                          Icons.favorite,
                                                          color: Colors.red,
                                                          size: 17,
                                                        )),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              )),
                    )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
