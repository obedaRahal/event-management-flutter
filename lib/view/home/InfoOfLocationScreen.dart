// ignore_for_file: prefer_const_constructors, non_constant_identifier_names, prefer_const_constructors_in_immutables, file_names, use_key_in_widget_constructors, prefer_const_literals_to_create_immutables, avoid_print, curly_braces_in_flow_control_structures, sized_box_for_whitespace, unused_import

import 'package:carousel_slider/carousel_slider.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/constatn/app_images.dart';
import 'package:event_management/controller/homeControllers/locationsController/InfoOfLocaController.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/widgets/INFOOFLOCATION/DialofForUpdateFeedback.dart';
import 'package:event_management/widgets/INFOOFLOCATION/DialogForAllComments.dart';
import 'package:event_management/widgets/widgetForAuth/custem_textformfiled.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:rating_summary/rating_summary.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class InfoOfLocationScreen extends StatefulWidget {
  const InfoOfLocationScreen({super.key});

  @override
  State<InfoOfLocationScreen> createState() => _InfoOfLocationScreenState();
}

class _InfoOfLocationScreenState extends State<InfoOfLocationScreen> {
  int indecatorInd = 0; //for sroll the pictures
  int selectedNumOfSrar = 6;
  double rating = 500.0;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            SingleChildScrollView(
              child: GetBuilder<InfoOfLocationControllerImp>(
                init: InfoOfLocationControllerImp(),
                builder: (controller) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Carousel Slider
                    CarouselSlider.builder(
                      itemCount: controller.urlImage.length,
                      itemBuilder: (BuildContext context, int itemIndex,
                          int pageViewIndex) {
                        late final Images = controller.urlImage;
                        return SizedBox(
                          width: double.infinity,
                          child: Stack(children: [
                            SizedBox(
                              height: 350,
                              width: double.infinity,
                              child: ClipRRect(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(20)),
                                  child: Image.network(Images[itemIndex],
                                      fit: BoxFit.cover)),
                            ),
                            Positioned(
                              left: 80,
                              top: 20,
                              child: CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.white,
                                child: IconButton(
                                  onPressed: () {
                                    Get.back();
                                  },
                                  icon: Icon(
                                    Icons.arrow_back_ios_new,
                                    color: AppColor.a,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 390,
                              top: 20,
                              child: CircleAvatar(
                                radius: 18,
                                backgroundColor: Colors.white,
                                child: IconButton(
                                  onPressed: () {
                                    //Get.back();
                                    print(controller
                                        .infoOfLocationModel!.is_favorite);
                                    if (controller
                                            .infoOfLocationModel!.is_favorite ==
                                        false) {
                                      controller.addItemToFav(
                                          controller.infoOfLocationModel!.id!,
                                          'location');
                                    } else {
                                      controller.removeItemToFav(
                                          controller.infoOfLocationModel!.id!,
                                          'location');
                                    }
                                  },
                                  icon: controller.infoOfLocationModel!
                                              .is_favorite ==
                                          false
                                      ? Icon(
                                          Icons.favorite_outline,
                                          color: Colors.red,
                                          size: 22,
                                        )
                                      : Icon(
                                          Icons.favorite,
                                          color: Colors.red,
                                          size: 22,
                                        ),
                                  padding: EdgeInsets.zero,
                                  alignment: Alignment.center,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 260,
                              left: 230,
                              child: buildIndicator(),
                            )
                          ]),
                        );
                      },
                      options: CarouselOptions(
                        height: 280,
                        autoPlayCurve: Curves.linear,
                        //aspectRatio: 160,
                        viewportFraction: 1.3,
                        initialPage: 0,
                        enableInfiniteScroll: false,
                        //reverse: false,
                        autoPlay: true,
                        autoPlayInterval: Duration(seconds: 3),
                        autoPlayAnimationDuration: Duration(milliseconds: 800),
                        enlargeCenterPage: true,
                        scrollDirection: Axis.horizontal,
                        onPageChanged: (index, reason) {
                          setState(() {
                            indecatorInd = index;
                          });
                        },
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),

                    // Title
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        controller.infoOfLocationModel?.name ?? '',
                        //"Oriental Restaurant",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,

                          color: AppColor.b,
                          fontFamily: 'OleoScript', // Use a cursive font
                        ),
                      ),
                    ),
                    SizedBox(height: 4),
                    // Information Grid
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Wrap(
                        spacing: 12.0, // gap between adjacent cards
                        runSpacing: 1.0, // gap between rows
                        children: [
                          InfoCard(
                            icon: Icons.map_outlined,
                            title: "governorate :".tr,
                            content:
                                '${controller.infoOfLocationModel?.governorate}',
                            colorOfBorder: Color(0xff5c2e1b),
                          ),
                          InfoCard(
                            icon: Icons.location_on_outlined,
                            title: "address :".tr,
                            content:
                                controller.infoOfLocationModel?.address ?? '',
                            colorOfBorder: Color(0xff5c2e1b),
                          ),
                          InfoCard(
                            icon: Icons.people_outline,
                            title: "capacity :".tr,
                            content:
                                ' ${controller.infoOfLocationModel?.capacity.toString()}',
                            colorOfBorder: Color(0xff9f526b),
                          ),
                          InfoCard(
                            icon: Icons.attach_money,
                            title: "reservat price :".tr,
                            content: controller
                                    .infoOfLocationModel?.reservationPrice
                                    .toString() ??
                                '',
                            colorOfBorder: Color(0xffb26e9f),
                          ),
                          InfoCard(
                            icon: Icons.access_time,
                            title: "open time :".tr,
                            content:
                                controller.infoOfLocationModel?.openTime ?? '',
                            colorOfBorder: Color(0xffb58fd4),
                          ),
                          InfoCard(
                            icon: Icons.access_time,
                            title: "closed time :".tr,
                            content: controller.infoOfLocationModel?.closeTime
                                    .toString() ??
                                '',
                            colorOfBorder: Color(0xffa6b5ff),
                          ),
                        ],
                      ),
                    ),
                    Divider(
                      thickness: 7,
                      color: Colors.grey[200],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'Contact Information'.tr,
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,

                          color: AppColor.b,
                          fontFamily: 'OleoScript', // Use a cursive font
                        ),
                      ),
                    ),
                    buildContactInfoCard(
                      controller.infoOfLocationModel?.adminName ?? '',
                      controller.infoOfLocationModel?.adminEmail ?? '',
                      controller.infoOfLocationModel?.adminPhoneNumber
                              .toString() ??
                          '',
                      //'','',''
                    ),

                    Divider(
                      thickness: 7,
                      color: Colors.grey[200],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'Ratings'.tr,
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,

                          color: AppColor.b,
                          fontFamily: 'OleoScript', // Use a cursive font
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Overall Rating'.tr,
                                style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff4a4a4a)),
                              ),
                              Text(
                                controller.locationStatisticModel?.averageRating
                                        .toString() ??
                                    '0',
                                style: TextStyle(
                                    fontSize: 50,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff4a4a4a)),
                              ),
                              RatingBarIndicator(
                                rating: (controller.locationStatisticModel
                                            ?.averageRating ??
                                        0)
                                    .toDouble(),
                                itemBuilder: (context, index) => Icon(
                                  Icons.star_rounded,
                                  color: Color(0xffe2d30c),
                                ),
                                itemCount: 5,
                                itemSize: 30.0,
                                direction: Axis.horizontal,
                                // unratedColor:  Color.fromARGB(255, 152, 149, 114),
                              ),
                            ],
                          ),
                          Container(
                            margin: EdgeInsets.symmetric(horizontal: 15),
                            height: 100, // Adjust the height as needed
                            child: VerticalDivider(
                                thickness: 1, color: Color(0xff4a4a4a)),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Total Rating'.tr,
                                style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff4a4a4a)),
                              ),
                              Text(
                                controller.locationStatisticModel?.totalRatings
                                        .toString() ??
                                    '0',
                                style: TextStyle(
                                    fontSize: 50,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff4a4a4a)),
                              ),
                              if (controller.locationStatisticModel != null)
                                Row(
                                  children: [
                                    if (controller
                                            .locationStatisticModel!.value ==
                                        2)
                                      Image.asset(
                                        'assets/image/shield-exclamation.png',
                                        height: 22,
                                      ),
                                    if (controller
                                            .locationStatisticModel!.value ==
                                        0)
                                      Image.asset(
                                        'assets/image/times-hexagon.png',
                                        height: 22,
                                      ),
                                      if (controller
                                            .locationStatisticModel!.value ==
                                        1)
                                    Image.asset(
                                      'assets/icon/check.png',
                                      height: 22,
                                    ),
                                    SizedBox(
                                      width: 6,
                                    ),

                                    if (controller
                                            .locationStatisticModel!.value ==
                                        2)
                                    Text(
                                      controller.locationStatisticModel
                                              ?.ratingMessage ??
                                          '',
                                      style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.grey),
                                    ),

                                     if (controller
                                            .locationStatisticModel!.value ==
                                        0)
                                    Text(
                                      controller.locationStatisticModel
                                              ?.ratingMessage ??
                                          '',
                                      style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.red),
                                    ),
                                     if (controller
                                            .locationStatisticModel!.value ==
                                        1)
                                    Text(
                                      controller.locationStatisticModel
                                              ?.ratingMessage ??
                                          '',
                                      style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500,
                                          color: Colors.green),
                                    ),
                                    
                                  ],
                                ),
                              // if(controller.locationStatisticModel
                              //                 ?.totalRatings !=
                              //             null )
                              // Row(
                              //   children: [
                              //     if (
                              //         controller.locationStatisticModel!
                              //                 .totalRatings! >
                              //             3.2)
                              //       Image.asset(
                              //         'assets/icon/check.png',
                              //         height: 22,
                              //       ),
                              //     SizedBox(
                              //       width: 6,
                              //     ),
                              //     Text(
                              //       controller.locationStatisticModel
                              //               ?.ratingMessage ??
                              //           '',
                              //       style: TextStyle(
                              //         fontSize: 18,
                              //         fontWeight: FontWeight.w500,
                              //         color: Colors.green,
                              //       ),
                              //     ),
                              //   ],
                              // )
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 35,
                    ),
                    // Padding(
                    //   padding: const EdgeInsets.symmetric(horizontal: 10),
                    //   child: Container(
                    //     height: 200,
                    //     width: 400,
                    //     child: RatingSummary(
                    //       showAverage: F,
                    //       counter: 13,
                    //       average: 3.846,
                    //       counterFiveStars: 5,
                    //       counterFourStars: 4,
                    //       counterThreeStars: 2,
                    //       counterTwoStars: 1,
                    //       counterOneStars: 1,
                    //     ),
                    //   ),
                    // ),
                    buildRatingRow(
                        'Excellent'.tr,
                        (controller.locationStatisticModel?.i5 ?? 0).toDouble(),
                        Color(0xff00aa77)),
                    buildRatingRow(
                        'Good'.tr,
                        (controller.locationStatisticModel?.i4 ?? 0).toDouble(),
                        Color(0xff07cd35)),
                    buildRatingRow(
                        'Average'.tr,
                        (controller.locationStatisticModel?.i3 ?? 0).toDouble(),
                        Color(0xfff5e300)),
                    buildRatingRow(
                        'Poor'.tr,
                        (controller.locationStatisticModel?.i2 ?? 0).toDouble(),
                        Color(0xffff9900)),
                    buildRatingRow(
                        'Bad'.tr,
                        (controller.locationStatisticModel?.i1 ?? 0).toDouble(),
                        Color(0xffef0000)),

                    Divider(
                      thickness: 7,
                      color: Colors.grey[200],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Reviews'.tr,
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: AppColor.b,
                              fontFamily: 'OleoScript', // Use a cursive font
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              print('see all comments');
                              //showAllCommentsDialog();
                              controller.getAllComments().then((_) {
                                showAllCommentsDialog(context);
                              });
                            },
                            child: Text(
                              'see all ?'.tr,
                              style: TextStyle(
                                fontSize: 20,
                                //fontWeight: FontWeight.bold,
                                color: AppColor.b,
                                fontFamily: 'OleoScript', // Use a cursive font
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    SingleChildScrollView(
                      padding: EdgeInsets.only(left: 8, bottom: 8),
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (int i = 6; i > 0; i--)
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedNumOfSrar = i;
                                  //selectedGovernoratename =
                                  //controller.governorateList[i];
                                  print(selectedNumOfSrar);
                                });
                                if (selectedNumOfSrar == 6)
                                  controller
                                      .setNumOfSelectedStarToBringReview(0);
                                else
                                  controller.setNumOfSelectedStarToBringReview(
                                      selectedNumOfSrar);
                                // controller
                                //     .setSelectedGoveroratToBringLocationsByGoverorate(
                                //         selectedGovernoratename ?? '');
                              },
                              child: Padding(
                                padding: EdgeInsets.only(right: 9),
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 5,
                                    horizontal: 18,
                                  ),
                                  decoration: BoxDecoration(
                                    color: selectedNumOfSrar == i
                                        ? AppColor.b
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: selectedNumOfSrar == i
                                          ? Colors.transparent
                                          : AppColor.b,
                                    ),
                                  ),
                                  child: Text(
                                    //'comment',
                                    i == 6 ? 'comment'.tr : '$i',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: 'OleoScript',
                                      color: selectedNumOfSrar == i
                                          ? Colors.white
                                          : AppColor.b,
                                    ),
                                  ),
                                ),
                              ),
                            )
                        ],
                      ),
                    ),

                    // Padding(
                    //     padding: const EdgeInsets.symmetric(horizontal: 10),
                    //     child: buildRowForComment(
                    //       'assets/image/obeda.JPG',
                    //       'Obeda Rahal',
                    //       'good place for wedding\n its simple and beautiful',
                    //       3.5,
                    //       '14/3/2024',
                    //     ))
                    GetBuilder<InfoOfLocationControllerImp>(
                        init: InfoOfLocationControllerImp(),
                        builder: (controller) => controller
                                .listOfThreeComment.isEmpty
                            ? Center(
                                child: Column(
                                children: [
                                  Image.asset(
                                    "assets/image/nodata.jpg",
                                    height: 200,
                                  ),
                                  //Text('${controller.messageForEmptyComm}')
                                ],
                              ))
                            //Center(child: Image.asset("assets/image/emptydata.jpg" ,height: 200,))
                            : Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: ListView.builder(
                                  shrinkWrap:
                                      true, // Ensures the ListView only takes up necessary space
                                  physics:
                                      NeverScrollableScrollPhysics(), // Disables scrolling for the inner ListView
                                  itemCount:
                                      controller.listOfThreeComment.length,
                                  itemBuilder: (context, index) {
                                    final comment =
                                        controller.listOfThreeComment[index];
                                    return buildRowForComment(
                                      //comment.profilePicture ?? '',
                                      //'assets/image/obeda.JPG',
                                      comment.profilePicture ??
                                          'assets/image/obeda.JPG',
                                      //'assets/image/placeholder.png', // Replace with actual image path if available
                                      comment.name ?? '',
                                      comment.comment ?? '',
                                      comment.rate?.toDouble() ?? 0,
                                      comment.date ?? '',
                                    );
                                  },
                                ),
                              )),
                    Divider(
                      thickness: 7,
                      color: Colors.grey[200],
                    ),

                    if (controller.DoIGiveOpinion == false)
                      Column(
                        //mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              'Write Your Reviews'.tr,
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: AppColor.b,
                                fontFamily: 'OleoScript', // Use a cursive font
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              'Rate :'.tr,
                              style: TextStyle(
                                fontSize: 20,
                                //fontWeight: FontWeight.bold,
                                color: Color(0xff494949),
                                //fontFamily: 'OleoScript', // Use a cursive font
                              ),
                            ),
                          ),
                          RatingBar(
                            //minRating: 0.5,
                            maxRating: 5,
                            initialRating: 0,
                            //onRatingUpdate: _onRatingUpdate,
                            allowHalfRating: true,
                            updateOnDrag: true,
                            //tapOnlyMode: T,
                            //ignoreGestures: T,
                            ratingWidget: RatingWidget(
                              full: Icon(
                                Icons.star_rounded,
                                color: Color(0xffe2d30c),
                              ),
                              half: Icon(
                                Icons.star_half_rounded,
                                color: Color(0xffe2d30c),
                              ),
                              empty: Icon(
                                Icons.star_rounded,
                                color: Colors.grey,
                              ),
                            ),
                            itemCount: 5,
                            itemSize: 50,
                            itemPadding: EdgeInsets.symmetric(horizontal: 3.0),
                            onRatingUpdate: (rating) {
                              this.rating = rating;
                              print(rating);
                            },
                          ),
                          //Text('$rating'),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              'Comment :'.tr,
                              style: TextStyle(
                                fontSize: 20,
                                //fontWeight: FontWeight.bold,
                                color: Color(0xff494949),
                                //fontFamily: 'OleoScript', // Use a cursive font
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 8),
                                  child: Container(
                                    height: 47,
                                    child: TextFormField(
                                      controller: controller.yourComment,
                                      //validator: validPassword,
                                      //obscureText: controller.isshowPassword,
                                      decoration: InputDecoration(
                                        hintText: 'Enter your opinion...'.tr,
                                        hintStyle: TextStyle(
                                          color: Colors.grey.shade400,
                                          fontSize: 15,
                                        ),
                                        //hintStyle: TextStyle(),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          borderSide: const BorderSide(
                                            width: 2,
                                            color: AppColor.borderTextForm,
                                            style: BorderStyle.solid,
                                          ),
                                        ),
                                        disabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          borderSide: const BorderSide(
                                            width: 2,
                                            color: Colors.grey,
                                            style: BorderStyle.solid,
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          borderSide: const BorderSide(
                                            width: 2,
                                            color: Colors.grey,
                                            style: BorderStyle.solid,
                                          ),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          borderSide: const BorderSide(
                                            // width: 2,
                                            color: Colors.grey,
                                            style: BorderStyle.solid,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              GetBuilder<InfoOfLocationControllerImp>(
                                //init: InfoOfLocationControllerImp(),
                                builder: (controller) {
                                  // if (controller.statusRequest ==
                                  //     StatusRequest.loading) {
                                  //   return Padding(
                                  //     padding: const EdgeInsets.only(right: 9),
                                  //     child: CircularProgressIndicator(),
                                  //   );
                                  // }
                                  //else

                                  return GestureDetector(
                                    onTap: () {
                                      controller.yourRating = rating;
                                      print(controller.yourComment);
                                      print(
                                          'yourRating ${controller.yourRating}');
                                      controller.setCommentAndRate();
                                    },
                                    child: Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 10),
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 8,
                                          horizontal: 15,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          border: Border.all(
                                              color: AppColor.b, width: 2),
                                        ),
                                        child: Text(
                                          'send'.tr,
                                          style: TextStyle(
                                            fontSize: 16,
                                            //fontFamily: 'OleoScript',
                                            color: AppColor.b,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),

                    // Divider(
                    //   thickness: 7,
                    //   color: Colors.grey[200],
                    // ),

                    if (controller.DoIGiveOpinion == true)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Text(
                                  'Your Reviews'.tr,
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    color: AppColor.b,
                                    fontFamily:
                                        'OleoScript', // Use a cursive font
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  //controller.yourRating = rating;
                                  print("update comment");
                                  print(controller.DoIGiveOpinion);
                                  UpdateFeedbackDialog(context);
                                  //print('yourRating ${controller.yourRating}');
                                  //controller.setCommentAndRate();
                                },
                                child: Padding(
                                  padding: EdgeInsets.only(right: 9, left: 9),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 3,
                                      horizontal: 15,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(30),
                                      border: Border.all(
                                          color: AppColor.b, width: 1),
                                    ),
                                    child: Text(
                                      'Update'.tr,
                                      style: TextStyle(
                                        fontSize: 16,
                                        //fontFamily: 'OleoScript',
                                        color: AppColor.b,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              'Rate :'.tr,
                              style: TextStyle(
                                fontSize: 20,
                                //fontWeight: FontWeight.bold,
                                color: Color(0xff494949),
                                //fontFamily: 'OleoScript', // Use a cursive font
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: RatingBarIndicator(
                              rating:
                                  controller.showUserFeedbackModel?.rate ?? 0,
                              itemBuilder: (context, index) => Icon(
                                Icons.star_rounded,
                                color: Color(0xffe2d30c),
                              ),
                              itemCount: 5,
                              itemSize: 40.0,
                              itemPadding: EdgeInsets.only(right: 5),
                              direction: Axis.horizontal,
                              // unratedColor:  Color.fromARGB(255, 152, 149, 114),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              'Your Comment :'.tr,
                              style: TextStyle(
                                fontSize: 20,
                                //fontWeight: FontWeight.bold,
                                color: Color(0xff494949),
                                //fontFamily: 'OleoScript', // Use a cursive font
                              ),
                            ),
                          ),
                          Container(
                            margin: EdgeInsets.all(10),
                            height: 70,
                            decoration: BoxDecoration(
                                color: Colors.red[300],
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10),
                                )),
                            child: Row(
                              children: [
                                Stack(
                                  children: [
                                    Container(
                                      //margin: EdgeInsets.all(10),
                                      height: 70,
                                      width: 300,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          border:
                                              Border.all(color: Colors.grey),
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(10),
                                          )),
                                      child: Center(
                                          child: Text(
                                        controller
                                                .showUserFeedbackModel?.comment
                                                .toString() ??
                                            'No comments yet'.tr,
                                      )),
                                    )
                                  ],
                                ),
                                Column(
                                  children: [
                                    Container(
                                      margin:
                                          EdgeInsets.symmetric(horizontal: 7),
                                      child: IconButton(
                                        icon: Icon(Icons.delete_sweep_outlined,
                                            size: 30, color: Colors.white),
                                        onPressed: () {
                                          print(controller
                                              .showUserFeedbackModel?.rate);
                                          controller.DellFeed();
                                        },
                                      ),
                                    ),
                                    Text(
                                      "Delete".tr,
                                      style: TextStyle(color: Colors.white),
                                    )
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),

                    SizedBox(height: 50),
                  ],
                ),
              ),
            ),

            Positioned(
                left: 0,
                right: 0,
                bottom: 3,
                child: Container(
                  height: 45,
                  width: double.infinity,
                  color: Colors.white,
                  child: GetBuilder<InfoOfLocationControllerImp>(
                      builder: (controller) => GestureDetector(
                            onTap: controller.maintenance == 0
                                ? () {
                                    //controller.yourRating = rating;
                                    //print(controller.yourComment);
                                    //print('yourRating ${controller.yourRating}');
                                    //controller.setCommentAndRate();
                                    print(controller.selectedLocationId);
                                    print(controller.selectedHostId);
                                    print(controller.selectedEventId);
                                    Get.toNamed(AppRoutes.reservationLocation,
                                        arguments: {
                                          'index':
                                              controller.selectedLocationId,
                                          'SelectedHost':
                                              controller.selectedHostId,
                                          'selectedEventId':
                                              controller.selectedEventId,
                                          'selectedLocationId':
                                              controller.infoOfLocationModel?.id
                                        });
                                  }
                                : null,
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Container(
                                height: 45,
                                width: double.infinity,
                                // padding: EdgeInsets.symmetric(
                                //   vertical: 8,
                                //   //horizontal: 80,
                                // ),
                                decoration: BoxDecoration(
                                  color: AppColor.b,
                                  borderRadius: BorderRadius.circular(35),
                                  border:
                                      Border.all(color: AppColor.b, width: 2),
                                ),
                                child: Center(
                                  child: Text(
                                    'Reservation Now'.tr,
                                    style: TextStyle(
                                      fontSize: 25,
                                      fontFamily: 'OleoScript',
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          )),
                ))
            //SizedBox(height: 10),)
          ],
        ),
      ),
    );
  }

  // Widget buildRowForComment(
  //     String img, String name, String comment, double rating, String date) {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: [
  //       ClipRRect(
  //           borderRadius: BorderRadius.circular(100),
  //           child: Image.network(
  //             img,
  //             height: 80,
  //             width: 80,

  //             /////////////اذا ضرب شي
  //             errorBuilder: (context, error, stackTrace) {
  //               return Image.asset(AppImage.maskUser);
  //             },
  //           )),
  //       Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         children: [
  //           Text(
  //             name,
  //             style: TextStyle(
  //                 fontSize: 18, color: Colors.black, fontFamily: 'OleoScript'),
  //           ),
  //           SingleChildScrollView(
  //             scrollDirection: Axis.horizontal,
  //             child: Row(
  //               children: [
  //                 Text(
  //                   comment,
  //                   style: TextStyle(
  //                       fontSize: 12,
  //                       color: Colors.black,
  //                       fontFamily: 'Poppins-Light'),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ],
  //       ),
  //       Column(
  //         crossAxisAlignment: CrossAxisAlignment.end,
  //         children: [
  //           RatingBarIndicator(
  //             rating: (rating).toDouble(),
  //             itemBuilder: (context, index) => Icon(
  //               Icons.star_rounded,
  //               color: Color(0xffe2d30c),
  //             ),
  //             itemCount: 5,
  //             itemSize: 20.0,
  //             direction: Axis.horizontal,
  //             // unratedColor:  Color.fromARGB(255, 152, 149, 114),
  //           ),
  //           SizedBox(
  //             height: 5,
  //           ),
  //           Text(
  //             date,
  //             style: TextStyle(
  //                 fontSize: 14,
  //                 color: Colors.grey[600],
  //                 fontFamily: 'OleoScript'),
  //           ),
  //         ],
  //       )
  //     ],
  //   );
  // }

  Widget buildRowForComment(
      String img, String name, String comment, double rating, String date) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: Image.network(
              img,
              height: 80,
              width: 80,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(AppImage.maskUser);
              },
            ),
          ),
          const SizedBox(
              width: 12), // Add some spacing between the image and the text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontFamily: 'OleoScript'),
                ),
                const SizedBox(
                    height: 4), // Add some spacing between name and comment
                Text(
                  comment,
                  style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black,
                      fontFamily: 'Poppins-Light'),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              RatingBarIndicator(
                rating: rating.toDouble(),
                itemBuilder: (context, index) => const Icon(
                  Icons.star_rounded,
                  color: Color(0xffe2d30c),
                ),
                itemCount: 5,
                itemSize: 20.0,
                direction: Axis.horizontal,
              ),
              const SizedBox(
                height: 5,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Text(
                  date,
                  style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontFamily: 'OleoScript'),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget buildRatingRow(String label, double value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.0, horizontal: 10),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              label,
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: LinearProgressIndicator(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              value: value,
              
              backgroundColor: Colors.grey.shade300,
              color: color,
              minHeight: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildIndicator() => AnimatedSmoothIndicator(
      curve: Curves.decelerate,
      effect: ExpandingDotsEffect(
        dotWidth: 9,
        dotHeight: 10,
        activeDotColor: Colors.white,
        dotColor: Colors.white,
        expansionFactor: 2,
      ),
      activeIndex: indecatorInd,
      count: 3);

  Widget buildContactInfoCard(
      String nameOwner, String emailOwner, String phoneOwner) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
      child: Container(
        height: 125,
        decoration: BoxDecoration(
          color: Color(0xfff2f2f2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  width: 95,
                  height: 125,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: Color(0xffff8984), width: 2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'name'.tr,
                        style: TextStyle(
                          color: Color(0xffff8984),
                          fontFamily: 'OleoScript',
                          fontSize: 20,
                        ),
                      ),
                      Divider(
                        thickness: 1.5,
                        color: Color(0xffff8984),
                        endIndent: 15,
                        indent: 15,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Center(
                          child: Text(
                            nameOwner,
                            style: TextStyle(
                              fontSize: 15,
                              color: Colors.grey[600],
                              fontFamily: 'OleoScript',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Email'.tr,
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontFamily: 'OleoScript',
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Text(
                              emailOwner,
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey[600],
                                fontFamily: 'OleoScript',
                              ),
                              overflow: TextOverflow.visible,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Divider(
                      thickness: 1,
                      indent: 5,
                      endIndent: 5,
                    ),
                    Row(
                      children: [
                        Text(
                          'Phone'.tr,
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontFamily: 'OleoScript',
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                Text(
                                  phoneOwner,
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: Colors.grey[600],
                                    fontFamily: 'OleoScript',
                                  ),
                                  overflow: TextOverflow.visible,
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.asset(
                                      'assets/image/syria.png',
                                      height: 18,
                                    ),
                                  ),
                                ),
                              ],
                            ),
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
}

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String content;
  final Color colorOfBorder;

  InfoCard(
      {required this.icon,
      required this.title,
      required this.content,
      required this.colorOfBorder});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      //width: (MediaQuery.of(context).size.width / 2) - 16, // Half of screen width minus padding
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5.0),
        child: Container(
          //height: 80,
          width: 180,
          padding: EdgeInsets.all(7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(17),
            border: Border.all(color: colorOfBorder, width: 2),
            color: Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            //mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "$title ",
                style: TextStyle(
                    fontSize: 21,
                    //fontWeight: FontWeight.bold,
                    color: colorOfBorder,
                    fontFamily: 'OleoScript'),
              ),
              //SizedBox(height: 3),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Icon(
                      icon,
                      color: Colors.grey[600],
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      content,
                      style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                          fontFamily: 'OleoScript'),
                    ),
                  ],
                ),
              ),
              // Divider(
              //   thickness: 2,
              //   color: Colors.grey[200],
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
