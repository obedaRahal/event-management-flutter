// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, non_constant_identifier_names, unused_import, file_names, avoid_print
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/constatn/app_routes.dart';
import 'package:event_management/controller/homeControllers/HostController.dart';
import 'package:event_management/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class HostsScreen extends StatefulWidget {
  const HostsScreen({super.key});
  @override
  State<HostsScreen> createState() => _HostsScreenState();
}

class _HostsScreenState extends State<HostsScreen> {
  int selectedGovernorateId = 0; //for the color of box in goverorate
  String? selectedGovernoratename; //to take the name of governorate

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
          title: GetBuilder<HostControllerImpl>(
            init: HostControllerImpl(),
            builder: (controller) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Text(
                  controller.selectedHostToDisplayInNextScr,
                  style: TextStyle(
                    color: AppColor.title,
                    fontSize: 24,
                    fontFamily: 'Poppins-SemiBold',
                  ),
                ),
              );
            },
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Text(
                "Sort By Governorate...".tr,
                style: TextStyle(fontSize: 20, color: AppColor.a),
              ),
            ),
            GetBuilder<HostControllerImpl>(
              init: HostControllerImpl(),
              builder: (controller) => SingleChildScrollView(
                padding: EdgeInsets.only(left: 15, bottom: 8,right: 10),
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    for (int i = 0; i < controller.governorateList.length; i++)
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedGovernorateId = i;
                            selectedGovernoratename =
                                controller.governorateList[i];
                            print(selectedGovernoratename);
                          });
                          controller
                              .setSelectedGoveroratToBringLocationsByGoverorate(
                                  selectedGovernoratename ?? '');
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              vertical: 5,
                              horizontal: 12,
                            ),
                            decoration: BoxDecoration(
                              color: selectedGovernorateId == i
                                  ? AppColor.b
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(11),
                              border: Border.all(
                                color: selectedGovernorateId == i
                                    ? Colors.transparent
                                    : AppColor.b,
                              ),
                            ),
                            child: Text(
                              controller.governorateList[i],
                              style: TextStyle(
                                fontSize: 12,
                                fontFamily: 'Poppins-Light',
                                color: selectedGovernorateId == i
                                    ? Colors.white
                                    : AppColor.b,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Divider(
              thickness: 7,
              color: Colors.grey[200],
            ),
            GetBuilder<HostControllerImpl>(
              init: HostControllerImpl(),
              builder: (controller) => controller.statusRequest ==
                      StatusRequest.loading
                  ? Expanded(
                      child: ListView.builder(
                        itemCount: 7, // Number of shimmer placeholders
                        itemBuilder: (context, index) {
                          return buildShimmerRestaurantCard();
                        },
                      ),
                    )
                  : Expanded(
                      child: ListView.builder(
                        itemCount: controller.AlllocationsList.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              print(controller.AlllocationsList[index].id);
                              print('maintenance is ${controller.AlllocationsList[index].maintenance}');
                              Get.toNamed(AppRoutes.InfoOfLocation, arguments: {
                                'index': controller.AlllocationsList[index].id,
                                'SelectedHost':controller.selectedhostIndex,
                                'selectedEventId':controller.selectedEventId,
                                'maintenance':controller.AlllocationsList[index].maintenance,
                              
                              });
                            },
                            child: buildRestaurantCard(
                              controller.AlllocationsList[index].name!,
                              controller.AlllocationsList[index].governorate!,
                              controller.AlllocationsList[index].openTime!,
                              controller.AlllocationsList[index].closeTime!,
                              controller.AlllocationsList[index].capacity!,
                              controller.AlllocationsList[index].logo!,
                              controller.AlllocationsList[index].maintenance!,
                            ),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildRestaurantCard(
    String name,
    String Governorate,
    String OpenTime,
    String CloseTime,
    int capacity,
    String image,
    int maintenance,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          color: Color(0xfff2f2f2),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    //"Oriental Restaurant",
                    style: TextStyle(
                      fontFamily: 'OleoScript',
                      fontSize: 21,
                      color: Color(0xFFa7642b),
                    ),
                  ),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      Image.asset('assets/icon/location.png', height: 20),
                      SizedBox(width: 8),
                      Text(
                        Governorate,
                        //"Damascus",
                        style: TextStyle(
                          fontFamily: 'OleoScript',
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      Image.asset('assets/icon/clock_open.png', height: 20),
                      SizedBox(width: 8),
                      Text(
                        "Open time :".tr,
                        style: TextStyle(
                          fontFamily: 'OleoScript',
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        OpenTime,
                        //"12:00 PM",
                        style: TextStyle(
                          fontFamily: 'OleoScript',
                          fontSize: 13,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      Image.asset('assets/icon/clock_close.png', height: 20),
                      SizedBox(width: 8),
                      Text(
                        "Closed time : ".tr,
                        style: TextStyle(
                          fontFamily: 'OleoScript',
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        CloseTime,
                        //"12:00 AM",
                        style: TextStyle(
                          fontFamily: 'OleoScript',
                          fontSize: 13,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                height: 140,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(23),
                ),
                clipBehavior: Clip.antiAliasWithSaveLayer,
                child: Stack(
                  children: [
                    Image.network(
                      image,
                      // .asset(
                      //   'assets/image/orientrest.jpg',
                      height: 250,
                      
                      fit: BoxFit.fill,
                      width: 250,
                    ),

                    if(maintenance==1)
                    Positioned(top: 6 ,left: 8,child: CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.warning ,color: Colors.red,size: 14,))),
                    Positioned(
                      top: 8,
                      right: 14,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.people, size: 10, color: Colors.black),
                            SizedBox(width: 4),
                            Text(
                              '$capacity',
                              //"400",
                              style: TextStyle(
                                fontFamily: 'OleoScript',
                                fontSize: 10,
                                color: Colors.black,
                              ),
                            ),
                          ],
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

  Widget buildShimmerRestaurantCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          color: Color(0xfff2f2f2),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 150,
                      height: 20,
                      color: Colors.grey[300],
                    ),
                    SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          color: Colors.grey[300],
                        ),
                        SizedBox(width: 8),
                        Container(
                          width: 100,
                          height: 20,
                          color: Colors.grey[300],
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          color: Colors.grey[300],
                        ),
                        SizedBox(width: 8),
                        Container(
                          width: 100,
                          height: 20,
                          color: Colors.grey[300],
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          color: Colors.grey[300],
                        ),
                        SizedBox(width: 8),
                        Container(
                          width: 100,
                          height: 20,
                          color: Colors.grey[300],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Container(
                  height: 140,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(23),
                  ),
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  child: Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        height: 140,
                        color: Colors.grey[300],
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.people, size: 10, color: Colors.black),
                              SizedBox(width: 4),
                              Container(
                                width: 20,
                                height: 10,
                                color: Colors.grey[300],
                              ),
                            ],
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
      ),
    );
  }
}
