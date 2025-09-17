// ignore_for_file: prefer_const_constructors, library_private_types_in_public_api, avoid_print

import 'package:carousel_slider/carousel_slider.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/constatn/app_images.dart';
import 'package:event_management/controller/PROFILECONTROLLER/General_Data_Controller.dart';
import 'package:event_management/controller/PROFILECONTROLLER/Privacy_data_Controller.dart';
import 'package:event_management/controller/homeControllers/home_controller.dart';
import 'package:event_management/model/ForHOME/MostBookedModel.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/view/home/NotificationScreen.dart';
import 'package:event_management/widgets/SETTINGS/RatingAppWidget.dart';
import 'package:event_management/widgets/SETTINGS/aboutUsWidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PrivacyDataControllerImp controllerPrivacy =
      Get.put(PrivacyDataControllerImp());
  GeneralDataControllerImp controllerGeneral =
      Get.put(GeneralDataControllerImp());
  int indecatorInd = 0; //for sroll the pictures


  HomeControllerImp controller =Get.put(HomeControllerImp());

  int selectedEventIndex =
      0; // State to track the index of the selected text eventttt
  int selectedhostIndex =
      0; // State to track the index of the selected text hostttttt
  String selectedHostToDisplayInNextScr = '';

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

  void showNotification() {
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
            child:  NotificationScreen());
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding:
                const EdgeInsets.only(left: 20, right: 20, bottom: 15, top: 3),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Row(
                children: [
                  Stack(
                    children: [
                      GestureDetector(
                        child: Icon(
                          Icons.notifications_none_outlined,
                          size: 40,
                          color: AppColor.a,
                        ),
                        onTap: () {
                          showNotification();
                        },
                      ),
                      
                      //if(controller.notificationsNum!=0)
                      GetBuilder<HomeControllerImp>(
                          init: HomeControllerImp(),
                          builder: (controller) => Positioned(
                                top: 0,
                                right: 0,
                                child: CircleAvatar(
                                  radius: 9,
                                  backgroundColor:
                                      const Color.fromARGB(255, 242, 102, 92),
                                  child: Text(
                                    '4',
                                    //'${controller.notificationsNum}',
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontFamily: "OleoScript",
                                        fontSize: 13),
                                  ),
                                ),
                              ))
                    ],
                  ),
                  Spacer(),
                  GestureDetector(
                    child: Image.asset(
                      'assets/image/profile.png',
                      height: 45,
                      width: 45,
                    ),
                    onTap: () {
                      //Get.to(());
                      Get.toNamed(AppRoutes.profileScreen);
                      print('profileee');
                      controllerPrivacy.getPrivacyData1();
                      controllerGeneral.getGeneralInfo();
                    },
                  )
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              'Choose Event'.tr,
              style: TextStyle(fontSize: 35, fontFamily: 'Poppins-Regular'),
            ),
          ),
          SizedBox(
            height: 18,
          ),

          GetBuilder<HomeControllerImp>(
              init: HomeControllerImp(),
              builder: (controller) =>
                  // Displaying the list of events
                  SingleChildScrollView(
                    padding: EdgeInsets.only(left: 15, bottom: 8),
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (int i = 0; i < controller.eventsList.length; i++)
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedEventIndex =
                                    i; // Update the selected index
                                controller.selectedEventId = i + 1;
                              });
                              // Update the selected event ID in the controller
                              controller.setSelectedEventIdToBringHost(
                                  controller.eventsList[i].id ?? 0);
                            },
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                controller.eventsList[i].name ?? 'events',
                                style: TextStyle(
                                  fontSize: 22,
                                  color: selectedEventIndex == i
                                      ? Color(0xFFa7642b)
                                      : Color(0xFFede0d5),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  )),

          GetBuilder<HomeControllerImp>(
            init: HomeControllerImp(),
            builder: (controller) => controller.statusRequest ==
                        StatusRequest.loading ||
                    controller.statusRequest == StatusRequest.serverfailure
                ? customShimmerForHosts()
                :
                // Use the controller's data to display the list of hosts

                SingleChildScrollView(
                    padding: EdgeInsets.only(left: 4),
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        // Iterate through the list of hosts
                        for (int i = 0; i < controller.hostsList.length; i++)
                          // Display a container for each host
                          SizedBox(
                            width: 220,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: GestureDetector(
                                onTap: () {
                                  print('${controller.hostsList[i].hostId}');
                                  print(controller.eventsList[i].id);
                                  setState(() {
                                    selectedhostIndex =
                                        controller.hostsList[i].hostId ??
                                            0; // Update the selected index
                                    selectedHostToDisplayInNextScr =
                                        controller.hostsList[i].hostName ??
                                            'host';
                                  });
                                  print(
                                      "selectedhostIndex $selectedhostIndex ");
                                  print(
                                      "selectedhostIndex $selectedhostIndex ");
                                  print(
                                      "selectedEventId ${controller.selectedEventId} ");
                                  Get.toNamed(AppRoutes.host, arguments: {
                                    'selectedhostIndex': selectedhostIndex,
                                    'selectedHost':
                                        selectedHostToDisplayInNextScr,
                                    'selectedEventId':
                                        controller.selectedEventId,

                                    ///error
                                  });
                                },
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    //
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(16),
                                      child: Image.network(
                                        controller.hostsList[i].picture ?? '',
                                        height: 280,
                                        //width: 220,
                                        fit: BoxFit.cover,
                                        //scale: 3,
                                      ),
                                    ),

                                    // Display the host's name
                                    Padding(
                                      padding: const EdgeInsets.only(left: 6),
                                      child: Text(
                                        controller.hostsList[i].hostName ?? '',
                                        style: TextStyle(
                                            fontSize: 20,
                                            color: Color(0xff67442c)),
                                      ),
                                    ),

                                    Row(
                                      children: [
                                        Image.asset(
                                          'assets/image/lamp.png',
                                          height: 30,
                                          width: 30,
                                        ),
                                        SizedBox(width: 4),
                                        Text(
                                          controller.hostsList[i]
                                                  .recommendedFor ??
                                              'RECOMMEND'.tr,
                                          style: TextStyle(
                                              color: Colors.grey[400]),
                                        ),
                                        // Text(
                                        //   '${controller.hostsList[i].hostId}',
                                        //   style:
                                        //       TextStyle(color: Colors.red[400]),
                                        // ),
                                      ],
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

          SizedBox(
            height: 20,
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              'Statistical Numbers'.tr,
              style: TextStyle(fontSize: 32, fontFamily: 'Poppins-Light'),
            ),
          ),
          // Using GetBuilder to rebuild the UI when the controller changes
          GetBuilder<HomeControllerImp>(
            init: HomeControllerImp(),
            builder: (controller) {
              // Use the controller's data to display the counts
              return SingleChildScrollView(
                //scrollDirection: Axis.horizontal,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        children: [
                          buildStatContainer(
                              context,
                              AppImage.location,
                              'Location'.tr,
                              controller.countModel?.locationCount.toString() ??
                                  '', () {
                            print('get location homweee');
                            Get.toNamed(AppRoutes.LocationCartHomeScreen);
                          }),
                          buildStatContainer(context, AppImage.food, 'Food'.tr,
                              controller.countModel?.foodCount.toString() ?? '',
                              () {
                            print('get food homweee');
                            Get.toNamed(AppRoutes.CartHomeInfoScreen,
                                arguments: {
                                  'cartType': 'food',
                                  'notAccessory': true
                                });
                          }),
                          buildStatContainer(
                              context,
                              AppImage.drink,
                              'Drink'.tr,
                              controller.countModel?.drinkCount.toString() ??
                                  '', () {
                            print('get drink homweee');
                            Get.toNamed(AppRoutes.CartHomeInfoScreen,
                                arguments: {
                                  'cartType': 'drink',
                                  'notAccessory': true
                                });
                          }),
                          buildStatContainer(
                              context,
                              AppImage.accessor,
                              'Accessor'.tr,
                              controller.countModel?.accessoryCount
                                      .toString() ??
                                  '', () {
                            print('get accessor homweee');
                            Get.toNamed(AppRoutes.CartHomeInfoScreen,
                                arguments: {
                                  'cartType': 'accessory',
                                  'notAccessory': false
                                });
                          }),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 11),
                      child: Container(
                        //color: Colors.red,
                        decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(20)),
                        width: 380,
                        child: InkWell(
                          onTap: () {
                            print('my cart');
                            Get.toNamed(
                              AppRoutes.MyCartForHomeScreen,
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 8),
                            child: Row(
                              children: [
                                Image.asset('assets/icon/cart.png', height: 25),
                                SizedBox(
                                  width: 10,
                                ),
                                Text(
                                  "My Cart".tr,
                                  style: TextStyle(
                                      color: AppColor.b,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Poppins-Light'),
                                ),
                                SizedBox(
                                  width: 170,
                                ),
                                Text(
                                  "${controller.countModel?.itemOfCard ?? 0} ${"Items".tr}",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Poppins-SemiBold'),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    // GestureDetector(
                    //   onTap: () {
                    //     print('showRatingApp');
                    //     showRatingApp();
                    //   },
                    //   child: Text('rating app'),
                    // ),
                    // GestureDetector(
                    //   onTap: () {
                    //     print('aboutUs');
                    //     showAboutUs();
                    //   },
                    //   child: Text('aboutUs'),
                    // ),
                    // Container(
                    //   width: 300,
                    //   height: 300,
                    //   decoration: BoxDecoration(
                    //     borderRadius: BorderRadius.circular(16),
                    //     border: Border.all(color: Colors.brown, width: 2),
                    //     image: const DecorationImage(
                    //       image: AssetImage(
                    //           'https://i.ibb.co/3vW9J3T/Qashle-cafe-original-image.jpg'),
                    //       fit: BoxFit.cover,
                    //     ),
                    //   ),
                    //   child: Center(
                    //     child: Text(
                    //       'Qashle cafe',
                    //       style: TextStyle(
                    //         fontSize: 24,
                    //         color: Colors.brown[300],
                    //         fontWeight: FontWeight.bold,
                    //         fontFamily: 'Pacifico',
                    //       ),
                    //     ),
                    //   ),
                    // ),
                    SizedBox(
                      height: 25,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 11),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Most Booked'.tr,
                            style: TextStyle(
                                fontSize: 32, fontFamily: 'Poppins-Light'),
                          ),
                          SizedBox(
                            width: 90,
                          ),
                          //buildIndicator()
                          GetBuilder<HomeControllerImp>(
                            id: 'carousel',
                            builder: (controller) {
                              return controller.buildIndicator();
                            },
                          ),
                        ],
                      ),
                    ),

                    if (controller.mostBookedList.isNotEmpty)
                      SizedBox(
                        height: 190,
                        //width: 380,
                        child: GetBuilder<HomeControllerImp>(
                          id: 'carousel',
                          builder: (controller) {
                            if (controller.statusRequest ==
                                StatusRequest.loading) {
                              return Center(child: CircularProgressIndicator());
                            } else if (controller.statusRequest ==
                                StatusRequest.success) {
                              return CarouselSlider.builder(
                                itemCount: controller.mostBookedList.length,
                                itemBuilder: (context, index, realIdx) {
                                  return BuildMostBook(
                                      controller.mostBookedList[index], index);
                                },
                                options: CarouselOptions(
                                  height: 190,
                                  viewportFraction: 0.8,
                                  //enlargeCenterPage: true,
                                  disableCenter: false,
                                  autoPlay: true,
                                  autoPlayAnimationDuration:
                                      Duration(seconds: 1),
                                  onPageChanged: (index, reason) {
                                    controller.onPageChanged(index, reason);
                                  },
                                ),
                              );
                            } else {
                              return Center(
                                  child:
                                      Image.asset('assets/image/nodata.jpg'));
                            }
                          },
                        ),
                      ),
                    // SizedBox(
                    //   height: 190,
                    //   width: 350,
                    //   child: GetBuilder<HomeControllerImp>(
                    //     //id: 'food',
                    //     builder: (controller) {
                    //       if (controller.statusRequest ==
                    //           StatusRequest.loading) {
                    //         return Center(child: CircularProgressIndicator());
                    //       } else if (controller.statusRequest ==
                    //           StatusRequest.success) {
                    //         return ListView.builder(
                    //           scrollDirection: Axis.horizontal,
                    //           //padding: const EdgeInsets.all(8),
                    //           itemCount: controller.mostBookedList.length,
                    //           itemBuilder: (context, index) {
                    //             return BuildMostBook(
                    //                 controller.mostBookedList[index], index);
                    //           },
                    //         );
                    //       } else {
                    //         return Center(
                    //             child: Image.asset('assets/image/nodata.jpg'));
                    //       }
                    //     },
                    //   ),
                    // ),
                    // Container(
                    //   width: 260,
                    //   height: 190,
                    //   decoration: BoxDecoration(
                    //       border: Border.all(color: AppColor.b),
                    //       borderRadius: BorderRadius.circular(26),
                    //       color: Colors.grey[200]),
                    //   child: Column(
                    //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //     children: [
                    //       Stack(
                    //         children: [
                    //           ClipRRect(
                    //             borderRadius: BorderRadius.circular(26),
                    //             child: Image.asset(
                    //               'assets/image/restaurant.jpg',
                    //               width: 270,
                    //               height: 150,
                    //               fit: BoxFit.fill,
                    //             ),
                    //           ),
                    //           Positioned(
                    //             top: 5,
                    //             left: 5,
                    //             child: CircleAvatar(
                    //                 radius: 18,
                    //                 backgroundColor: Colors.white,
                    //                 child: Text(
                    //                   '5',
                    //                   style: TextStyle(
                    //                     fontSize: 20,
                    //                     color: AppColor.b,
                    //                     fontWeight: FontWeight.bold,
                    //                     fontFamily: 'OleoScript',
                    //                   ),
                    //                 )),
                    //           )
                    //         ],
                    //       ),
                    //       Center(
                    //           child: Text(
                    //         'Qashle cafe',
                    //         style: TextStyle(
                    //           fontSize: 22,
                    //           color: AppColor.b,
                    //           fontWeight: FontWeight.bold,
                    //           fontFamily: 'OleoScript',
                    //         ),
                    //       ))
                    //     ],
                    //   ),
                    // )
                    // RatingBar(
                    //   //minRating: 0.5,
                    //   maxRating: 5,
                    //   initialRating: 0,
                    //   //onRatingUpdate: _onRatingUpdate,
                    //   allowHalfRating: true,
                    //   updateOnDrag: true,
                    //   //tapOnlyMode: T,
                    //   //ignoreGestures: T,
                    //   ratingWidget: RatingWidget(
                    //     full: Icon(
                    //       Icons.star_rounded,
                    //       color: Color(0xffe2d30c),
                    //     ),
                    //     half: Icon(
                    //       Icons.star_half_rounded,
                    //       color: Color(0xffe2d30c),
                    //     ),
                    //     empty: Icon(
                    //       Icons.star_rounded,
                    //       color: Colors.grey,
                    //     ),
                    //   ),
                    //   itemCount: 5,
                    //   itemSize: 40,
                    //   itemPadding: EdgeInsets.symmetric(horizontal: 3.0),
                    //   onRatingUpdate: (rating) {
                    //     controller.ratingUser = rating;
                    //     print(rating);
                    //   },
                    // ),
                  ],
                ),
              );
            },
          ),
        ]),
      ),
    );
  }

  // ignore: non_constant_identifier_names
  Widget BuildMostBook(MostBookedModel item, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 11),
      child: Container(
        //width: 260,
        height: 190,
        decoration: BoxDecoration(
            border: Border.all(color: AppColor.b, width: 2),
            borderRadius: BorderRadius.circular(28),
            color: Colors.grey[200]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(26),
                  child: Image.network(
                    item.picture ?? 'assets/image/restaurant.jpg',
                    width: 290,
                    height: 150,
                    fit: BoxFit.fill,
                  ),
                ),
                Positioned(
                  top: 5,
                  left: 5,
                  child: CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white,
                      child: Text(
                        '${item.reservationsCount}',
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColor.b,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'OleoScript',
                        ),
                      )),
                )
              ],
            ),
            Center(
                child: Text(
              item.name ?? 'noname',
              style: TextStyle(
                fontSize: 22,
                color: AppColor.b,
                fontWeight: FontWeight.bold,
                fontFamily: 'OleoScript',
              ),
            )),
            SizedBox(
              height: 2,
            )
          ],
        ),
      ),
    );
  }

  // Widget buildIndicator() => AnimatedSmoothIndicator(
  //     curve: Curves.decelerate,
  //     effect: ExpandingDotsEffect(
  //       dotWidth: 9,
  //       dotHeight: 10,
  //       activeDotColor: Colors.red,
  //       dotColor: Colors.black,
  //       expansionFactor: 2,
  //     ),
  //     activeIndex: indecatorInd,
  //     count: 3);

  // Widget buildIndicator() => AnimatedSmoothIndicator(
  //       curve: Curves.decelerate,
  //       effect: WormEffect(
  //         dotWidth: 9,
  //         dotHeight: 9,
  //         activeDotColor: Colors.black,
  //         dotColor: Colors.grey, // Change to your desired inactive color
  //         spacing: 8, // Adjust spacing between dots
  //       ),
  //       activeIndex: indecatorInd,
  //       count: 3,
  //     );
  // Helper method to build the container
  Widget buildStatContainer(BuildContext context, String assetPath,
      String title, String count, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 85,
        height: 130,
        margin: EdgeInsets.symmetric(horizontal: 4),
        //padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(25),
          color: Colors.grey[200],
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Image.asset(
            assetPath,
            scale: 13,
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            title,
            style: TextStyle(fontFamily: 'Poppins-SemiBold', fontSize: 13),
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            count,
            style: TextStyle(fontFamily: 'Poppins-SemiBold', fontSize: 16),
          ),
        ]),
      ),
    );
  }
}

Widget customShimmerForHosts() {
  return Shimmer.fromColors(
    baseColor: Colors.grey[300] ?? Colors.white,
    highlightColor: Colors.grey[100] ?? Colors.white,
    child: SingleChildScrollView(
      padding: EdgeInsets.only(left: 4),
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (int i = 0; i < 5; i++) // assuming 5 hosts
            SizedBox(
              width: 220,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 250,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      width: 80,
                      height: 15,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        SizedBox(
                          width: 4,
                        ),
                        Container(
                          width: 120,
                          height: 15,
                          decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ],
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
