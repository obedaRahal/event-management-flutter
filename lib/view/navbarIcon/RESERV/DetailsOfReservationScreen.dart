// ignore_for_file: prefer_const_constructors, file_names, prefer_const_literals_to_create_immutables, sized_box_for_whitespace, deprecated_member_use, avoid_unnecessary_containers, avoid_print
import 'package:carousel_slider/carousel_slider.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/OrderRESERV/DetailOFOrderResController.dart';
import 'package:event_management/localization/changelocal.dart';
import 'package:event_management/localization/custom_butten_language.dart';
import 'package:event_management/model/ForOrderRes/SupplementsModel.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/widgets/orderRESEV/customTextFieldForOrderDetail.dart';
import 'package:event_management/widgets/timer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailsOfReservationScreen extends StatelessWidget {
  const DetailsOfReservationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    LocaleController localeController = Get.find();

    return SafeArea(
        child: Scaffold(
      body: SingleChildScrollView(
        child: Stack(children: [
          GetBuilder<DetailOFOrderResControllerImpl>(
            init: DetailOFOrderResControllerImpl(),
            builder: (controller) => SizedBox(
              height: 420,
              width: double.infinity,
              child: 
              Stack(
  children: [
    SizedBox(
      height: 400,
      width: double.infinity,
      child: CarouselSlider(
        options: CarouselOptions(
          height: 400,
          autoPlayCurve: Curves.linear,
          viewportFraction: 1.3,
          enableInfiniteScroll: false,
          autoPlay: true,
          autoPlayInterval: Duration(seconds: 3),
          autoPlayAnimationDuration: Duration(milliseconds: 800),
          enlargeCenterPage: true,
          scrollDirection: Axis.horizontal,
        ),
        items: controller.urlImage.map((url) {
          return Builder(
            builder: (BuildContext context) {
              return Container(
                width: MediaQuery.of(context).size.width,
                margin: EdgeInsets.symmetric(horizontal: 5.0),
                child: Image.network(
                  url,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Image.asset(
                      'assets/image/restaurant.jpg',
                      fit: BoxFit.cover,
                    );
                  },
                ),
              );
            },
          );
        }).toList(),
      ),
    ),
    PositionedDirectional(
      start: 15,
      top: 15,
      child: CircleAvatar(
        radius: 18,
        backgroundColor: Colors.white,
        child: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: AppColor.b,
            size: 20,
          ),
        ),
      ),
    ),
    if (controller.isMineSelected)
      PositionedDirectional(
        end: 15, // Adjusted to `end` for RTL support
        top: 15,
        child: Container(
          width: 55,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              'Mine'.tr,
              style: TextStyle(
                fontFamily: 'OleoScript',
                fontSize: 18,
                color: AppColor.b,
              ),
            ),
          ),
        ),
      ),
    if (!controller.isMineSelected)
      PositionedDirectional(
        end: 15, // Adjusted to `end` for RTL support
        top: 15,
        child: Container(
          width: 55,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              'Public'.tr,
              style: TextStyle(
                fontFamily: 'OleoScript',
                fontSize: 18,
                color: AppColor.b,
              ),
            ),
          ),
        ),
      ),
  ],
)

              // Stack(
              //   children: [
              //     SizedBox(
              //       height: 400,
              //       width: double.infinity,
              //       child: CarouselSlider(
              //         options: CarouselOptions(
              //           height: 400,
              //           autoPlayCurve: Curves.linear,
              //           //aspectRatio: 160,
              //           viewportFraction: 1.3,
              //           //initialPage: 0,
              //           enableInfiniteScroll: false,
              //           //reverse: false,
              //           autoPlay: true,
              //           autoPlayInterval: Duration(seconds: 3),
              //           autoPlayAnimationDuration: Duration(milliseconds: 800),
              //           enlargeCenterPage: true,
              //           scrollDirection: Axis.horizontal,
              //         ),
              //         items: controller.urlImage.map((url) {
              //           return Builder(
              //             builder: (BuildContext context) {
              //               return Container(
              //                 width: MediaQuery.of(context).size.width,
              //                 margin: EdgeInsets.symmetric(horizontal: 5.0),
              //                 child: Image.network(
              //                   url,
              //                   fit: BoxFit.cover,
              //                   errorBuilder: (context, error, stackTrace) {
              //                     return Image.asset(
              //                         'assets/image/restaurant.jpg',
              //                         fit: BoxFit.cover);
              //                   },
              //                 ),
              //               );
              //             },
              //           );
              //         }).toList(),
              //       ),
              //     ),
              //     Positioned(
              //       left: 15,
              //       top: 15,
              //       child: CircleAvatar(
              //         radius: 18,
              //         backgroundColor: Colors.white,
              //         child: IconButton(
              //           onPressed: () {
              //             Get.back();
              //           },
              //           icon: Icon(
              //             Icons.arrow_back_ios_new,
              //             color: AppColor.b,
              //             size: 20,
              //           ),
              //         ),
              //       ),
              //     ),
              //     if (controller.isMineSelected)
              //       Positioned(
              //         left: 320,
              //         top: 15,
              //         child: Container(
              //           width: 55,
              //           decoration: BoxDecoration(
              //             color: Colors.white,
              //             borderRadius: BorderRadius.circular(20),
              //           ),
              //           child: Center(
              //             child: Text(
              //               'Mine'.tr,
              //               style: TextStyle(
              //                 fontFamily: 'OleoScript',
              //                 fontSize: 18,
              //                 color: AppColor.b,
              //               ),
              //             ),
              //           ),
              //         ),
              //       ),
              //     if (!controller.isMineSelected)
              //       Positioned(
              //         left: 320,
              //         top: 15,
              //         child: Container(
              //           width: 55,
              //           decoration: BoxDecoration(
              //             color: Colors.white,
              //             borderRadius: BorderRadius.circular(20),
              //           ),
              //           child: Center(
              //             child: Text(
              //               'Public'.tr,
              //               style: TextStyle(
              //                 fontFamily: 'OleoScript',
              //                 fontSize: 18,
              //                 color: AppColor.b,
              //               ),
              //             ),
              //           ),
              //         ),
              //       ),
              //   ],
              // ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 220),
            child: Center(
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35)),
                child: Container(
                  width: double.infinity,
                  color: Colors.white,
                  child: GetBuilder<DetailOFOrderResControllerImpl>(
                    init: DetailOFOrderResControllerImpl(),
                    builder: (controller) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'General'.tr,
                                  style: TextStyle(
                                    fontFamily: 'OleoScript',
                                    fontSize: 34,
                                    color: AppColor.b,
                                    //fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (controller.isMineSelected)
                                  if (controller.generalEventModel != null)
                                    CountdownTimer(
                                      targetTime: DateTime.now().add(
                                        parseDuration(
                                          controller.generalEventModel?.days ??
                                              '0',
                                          controller.generalEventModel?.time ??
                                              '00:00',
                                        ),
                                      ),
                                      fontSizeOfTime: 25,
                                      fontSizeOfUnit: 14,
                                      fontSizeOfDOT: 20,
                                    ),
                                if (!controller.isMineSelected)
                                  Container(
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.group_add_outlined,
                                          color: Color(0xff595766),
                                        ),
                                        SizedBox(
                                          width: 4,
                                        ),
                                        if (controller.generalEventModel !=
                                            null)
                                          Text(
                                            //////////////هون تعديل حسب تابع ال public
                                            "${controller.generalEventModel!.num_people_joined}",
                                            style: TextStyle(
                                              fontFamily: 'OleoScript',
                                              fontSize: 22,
                                              color: Color(0xff595766),
                                              //fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          if (controller.generalEventModel != null)
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  dateStatStarEndColumn(
                                      Icon(
                                        Icons.calendar_month_outlined,
                                        size: 29,
                                        color: Color(0xff0d95d3),
                                      ),
                                      controller.generalEventModel!.date ??
                                          'no date',
                                      //'12-4-2024',
                                      'Date'.tr),
                                  Container(
                                    height: 75,
                                    child: VerticalDivider(
                                      thickness: 1,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  dateStatStarEndColumn(
                                      Icon(
                                        Icons.category,
                                        size: 29,
                                        color: Colors.orange,
                                      ),
                                      controller.generalEventModel!.verified ??
                                          'no date',
                                      'Status'.tr),
                                  Container(
                                    height: 75,
                                    child: VerticalDivider(
                                      thickness: 1,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  dateStatStarEndColumn(
                                      Icon(
                                        Icons.timer,
                                        size: 29,
                                        color: Colors.green,
                                      ),
                                      controller.generalEventModel!.startTime ??
                                          '12:00 pm',
                                      'Start'.tr),
                                  Container(
                                    height: 75,
                                    child: VerticalDivider(
                                      thickness: 1,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  dateStatStarEndColumn(
                                      Icon(
                                        Icons.timer_off,
                                        size: 29,
                                        color: Colors.red,
                                      ),
                                      controller.generalEventModel!.endTime ??
                                          '12:00 am',
                                      'End'.tr),
                                ],
                              ),
                            ),
                          Divider(
                            thickness: 7,
                            color: Colors.grey[200],
                          ),
                          if (controller.isMineSelected)
                            Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Details'.tr,
                                        style: TextStyle(
                                          fontFamily: 'OleoScript',
                                          fontSize: 35,
                                          color: AppColor.b,
                                          //fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Container(
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.group_add_outlined,
                                              color: Color(0xff595766),
                                              size: 28,
                                            ),
                                            SizedBox(
                                              width: 4,
                                            ),
                                            if (controller.detailsEventModel !=
                                                null)
                                              Text(
                                                controller.detailsEventModel!
                                                        .numPeopleJoined ??
                                                    '',
                                                style: TextStyle(
                                                  fontFamily: 'OleoScript',
                                                  fontSize: 22,
                                                  color: Color(0xff595766),
                                                  //fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          if (controller.isMineSelected)
                            Container(
                              //height: 120,
                              padding: EdgeInsets.all(10.0),
                              margin: EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              decoration: BoxDecoration(
                                color: Color(0xFFFFF2E5),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: Color(0xFFD08B6A),
                                  width: 2,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'DEAR USER :'.tr,
                                    style: TextStyle(
                                      fontFamily: 'OleoScript',
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF4a4b5e),
                                    ),
                                  ),
                                  Text(
                                    'All accessory ordered will be brought from the nearest warehouse to the event location you have chosen in advance, thank you for trusting us.'
                                        .tr,
                                    style: TextStyle(
                                      fontFamily: 'OleoScript',
                                      fontSize: 14,
                                      fontStyle: FontStyle.italic,
                                      color: Color(0xFF8D7D7A),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          if (controller.isMineSelected)
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 10),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Num of invites'.tr,
                                        style: TextStyle(
                                          fontSize: 21,
                                          color: AppColor.b,
                                          fontFamily: 'OleoScript',
                                        ),
                                      ),
                                      if (controller.detailsEventModel != null)
                                        SizedBox(
                                          height: 30,
                                          width: 130,
                                          child: CustomTextFieldForOrderDetail(
                                            //inputType: TextInputType.number,
                                            myController: controller.numOfInv,
                                            hintText:
                                                '${controller.detailsEventModel!.numPeopleInvited}',
                                            icon: Icons.people,
                                            iconSize: 30.0,
                                            dividerHeight: 45.0,
                                            // validator: (value) {
                                            //   if (value == null || value.isEmpty) {
                                            //     return 'Please enter the number of invites';
                                            //   }
                                            //   return null;
                                            // },
                                          ),
                                        ),
                                    ],
                                  ),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Invitation type'.tr,
                                        style: TextStyle(
                                          fontSize: 21,
                                          color: AppColor.b,
                                          fontFamily: 'OleoScript',
                                        ),
                                      ),
                                      if (controller.detailsEventModel != null)
                                        SizedBox(
                                          height: 30,
                                          width: 130,
                                          child:
                                              // DropdownButtonFormField<String>(
                                              //   value:
                                              //       (controller.detailsEventModel!
                                              //                       .invitationType !=
                                              //                   'Public' &&
                                              //               controller
                                              //                       .detailsEventModel!
                                              //                       .invitationType !=
                                              //                   'public' &&
                                              //               controller
                                              //                       .detailsEventModel!
                                              //                       .invitationType !=
                                              //                   'Private' &&
                                              //               controller
                                              //                       .detailsEventModel!
                                              //                       .invitationType !=
                                              //                   'private')
                                              //           ? null
                                              //           : controller
                                              //               .detailsEventModel!
                                              //               .invitationType,
                                              //   onChanged: (newValue) {
                                              //     controller.invType.text = newValue!;
                                              //     controller.update();
                                              //   },
                                              //   decoration: InputDecoration(
                                              //     hintText: 'Select Type',
                                              //     hintStyle: TextStyle(
                                              //         color: Colors.grey,
                                              //         fontSize: 14),
                                              //     prefixIcon: Padding(
                                              //       padding:
                                              //           const EdgeInsets.symmetric(
                                              //               horizontal: 0),
                                              //       child: Container(
                                              //         child: Row(
                                              //           mainAxisSize:
                                              //               MainAxisSize.min,
                                              //           children: [
                                              //             Padding(
                                              //               padding: const EdgeInsets
                                              //                   .symmetric(
                                              //                   horizontal: 10),
                                              //               child: Icon(Icons.mic,
                                              //                   color: Colors.grey,
                                              //                   size: 20),
                                              //             ),
                                              //             Container(
                                              //               height: 25,
                                              //               width: 1,
                                              //               child: VerticalDivider(),
                                              //             ),
                                              //             SizedBox(width: 6),
                                              //           ],
                                              //         ),
                                              //       ),
                                              //     ),
                                              //     contentPadding:
                                              //         EdgeInsets.symmetric(
                                              //             vertical: 0,
                                              //             horizontal: 0.0),
                                              //     border: OutlineInputBorder(
                                              //       borderRadius: BorderRadius.all(
                                              //           Radius.circular(10)),
                                              //       borderSide:
                                              //           BorderSide(color: AppColor.b),
                                              //     ),
                                              //     enabledBorder: OutlineInputBorder(
                                              //       borderRadius: BorderRadius.all(
                                              //           Radius.circular(10.0)),
                                              //       borderSide:
                                              //           BorderSide(color: AppColor.b),
                                              //     ),
                                              //     focusedBorder: OutlineInputBorder(
                                              //       borderRadius: BorderRadius.all(
                                              //           Radius.circular(10.0)),
                                              //       borderSide:
                                              //           BorderSide(color: AppColor.b),
                                              //     ),
                                              //   ),
                                              //   items: <String>[
                                              //     'Public',
                                              //     'public',
                                              //     'Private',
                                              //     'private'
                                              //   ].map<DropdownMenuItem<String>>(
                                              //       (String value) {
                                              //     return DropdownMenuItem<String>(
                                              //       value: value,
                                              //       child: Text(
                                              //         value,
                                              //         style: TextStyle(
                                              //             color: Colors.grey),
                                              //       ),
                                              //     );
                                              //   }).toList(),
                                              //   // validator: (value) {
                                              //   //   if (value == null || value.isEmpty) {
                                              //   //     return 'Please select an invitation type';
                                              //   //   }
                                              //   //   return null;
                                              //   // },
                                              // ),

                                              DropdownButtonFormField<String>(
                                            value: controller.detailsEventModel!
                                                            .invitationType !=
                                                        'Public'.tr &&
                                                    controller
                                                            .detailsEventModel!
                                                            .invitationType !=
                                                        'Private'.tr
                                                ? null
                                                : controller.detailsEventModel!
                                                    .invitationType,
                                            onChanged: (newValue) {
                                              if (newValue != null) {
                                                if (newValue == 'Public'.tr ||
                                                    newValue == 'عام' ||
                                                    newValue == '民眾' ||
                                                    newValue == 'publique' ||
                                                    newValue == 'öffentlich' ||
                                                    newValue == 'जनता' ||
                                                    newValue == 'публичный' ||
                                                    newValue == 'pública') {
                                                  controller.invType.text =
                                                      'Public';
                                                } else if (newValue ==
                                                        'Private'.tr ||
                                                    newValue == 'خاص' ||
                                                    newValue == '私人的' ||
                                                    newValue == 'Privée' ||
                                                    newValue == 'Privat' ||
                                                    newValue == 'निजी' ||
                                                    newValue == 'Частный' ||
                                                    newValue == 'Privada') {
                                                  controller.invType.text =
                                                      'Private';
                                                }
                                              }
                                              controller.update();
                                              print('invType ${controller.invType}');
                                            },
                                            decoration: InputDecoration(
                                              hintText: 'Select Type'.tr,
                                              hintStyle: TextStyle(
                                                  color: Colors.grey,
                                                  fontSize: 14),
                                              prefixIcon: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 0),
                                                child: Container(
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 10),
                                                        child: Icon(
                                                            Icons
                                                                .campaign_outlined,
                                                            color: Colors.grey,
                                                            size: 20),
                                                      ),
                                                      Container(
                                                        height: 29,
                                                        width: 1,
                                                        child:
                                                            VerticalDivider(),
                                                      ),
                                                      SizedBox(width: 6),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      vertical: 0,
                                                      horizontal: 0.0),
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(10)),
                                                borderSide: BorderSide(
                                                    color: AppColor.b),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(10.0)),
                                                borderSide: BorderSide(
                                                    color: AppColor.b),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(10.0)),
                                                borderSide: BorderSide(
                                                    color: AppColor.b),
                                              ),
                                            ),
                                            items: <String>[
                                              'Public'.tr,
                                              'Private'.tr
                                            ].map<DropdownMenuItem<String>>(
                                                (String value) {
                                              return DropdownMenuItem<String>(
                                                value: value,
                                                child: Text(
                                                  value,
                                                  style: TextStyle(
                                                      color: Colors.grey),
                                                ),
                                              );
                                            }).toList(),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please select an invitation type';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          if (controller.detailsEventModel != null)
                            if (controller.isMineSelected)
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Description'.tr,
                                      style: TextStyle(
                                        fontSize: 21,
                                        color: AppColor.b,
                                        fontFamily: 'OleoScript',
                                      ),
                                    ),
                                    SizedBox(
                                      height: 33,
                                      width: 350,
                                      child: CustomTextFieldForOrderDetail(
                                        //inputType: TextInputType.number,
                                        myController: controller.desc,
                                        hintText:
                                            '${controller.detailsEventModel!.description}',
                                        icon: Icons.description_outlined,
                                        iconSize: 30.0,
                                        dividerHeight: 45.0,
                                        // validator: (value) {
                                        //   if (value == null || value.isEmpty) {
                                        //     return 'Please enter the number of invites';
                                        //   }
                                        //   return null;
                                        // },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                          SizedBox(
                            height: 10,
                          ),
                          if (controller.generalEventModel != null)
                            if (controller.isMineSelected)
                              if (controller.generalEventModel!.status!)
                                Container(
                                  height: 35,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                        left: 290, right: 20),
                                    child: ElevatedButton(
                                      style: ButtonStyle(
                                        backgroundColor:
                                            MaterialStateProperty.all(
                                          AppColor.b,
                                        ),
                                      ),
                                      onPressed: controller
                                                  .generalEventModel!.status ==
                                              true
                                          ? () {
                                              //print(controller.generalEventModel?.days);
                                              print(
                                                  'isMineSelected ${controller.isMineSelected}');
                                              print(
                                                  'orderId ${controller.orderId}');
                                              print(
                                                  'location_id ${controller.generalEventModel!.location_id}');
                                              print(controller.numOfInv);
                                              print(controller.invType);
                                              print(controller.desc);
                                              //if (controller.numOfInv == 0)
                                              controller.updateDetails();
                                            }
                                          : null,
                                      child: Text(
                                        '  Save   '.tr,
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontFamily: 'OleoScript',
                                            fontSize: 18),
                                      ),
                                    ),
                                  ),
                                ),

                          //                       ElevatedButton(
                          //   style: ButtonStyle(
                          //     backgroundColor: MaterialStateProperty.all(
                          //       AppColor.b,
                          //     ),
                          //   ),
                          //   onPressed: () {
                          //     print('isMineSelected ${controller.isMineSelected}');
                          //     print('orderId ${controller.orderId}');
                          //     print(controller.numOfInv);
                          //     print(controller.invType);
                          //     print(controller.desc);

                          //     // Check if numOfInv is empty and set it to detailsEventModel.numPeopleInvited if it is
                          //     if (controller.numOfInv.text.isEmpty) {
                          //       controller.numOfInv.text = controller.detailsEventModel!.numPeopleInvited.toString();
                          //     }

                          //     controller.updateDetails();
                          //   },
                          //   child: Text(
                          //     'Save',
                          //     style: TextStyle(
                          //       color: Colors.white,
                          //       fontFamily: 'OleoScript',
                          //       fontSize: 18,
                          //     ),
                          //   ),
                          // );
                          if (controller.isMineSelected)
                            SizedBox(
                              height: 10,
                            ),
                          if (controller.isMineSelected)
                            Divider(
                              thickness: 7,
                              color: Colors.grey[200],
                            ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              'Supplements'.tr,
                              style: TextStyle(
                                fontFamily: 'OleoScript',
                                fontSize: 35,
                                color: AppColor.b,
                                //fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'food '.tr,
                                  style: TextStyle(
                                      fontFamily: 'OleoScript',
                                      fontSize: 24,
                                      color: Color(0xff595766),
                                      fontWeight: FontWeight.bold
                                      //fontWeight: FontWeight.bold,
                                      ),
                                ),
                                Container(
                                  width: 200,
                                  child: Divider(
                                    thickness: 3,
                                    color: Color(0xffe9e9f0),
                                  ),
                                ),
                                InkWell(
                                    onTap: () {
                                      controller.toggleCloseFood();
                                    },
                                    child: controller.closeFood == false
                                        ? Icon(
                                            Icons.arrow_drop_up_rounded,
                                            size: 40,
                                            color: Color(0xff595766),
                                          )
                                        : Icon(
                                            Icons.arrow_drop_down_rounded,
                                            size: 40,
                                            color: Color(0xff595766),
                                          )),
                              ],
                            ),
                          ),
                          GetBuilder<DetailOFOrderResControllerImpl>(
                            //id: 'food',
                            init: DetailOFOrderResControllerImpl(),
                            builder: (controller) {
                              return Column(
                                children: List.generate(
                                  controller.closeFood
                                      ? controller.closingArray.length
                                      : controller.ListFoodSupplement.length,
                                  (index) {
                                    var item = controller.closeFood
                                        ? controller.closingArray[index]
                                        : controller.ListFoodSupplement[index];
                                    return _buildMenuItemCard(
                                      item,
                                      index,
                                      'food',
                                      () => controller.removeItemFromSupplement(
                                          item.id ?? 0, 'food'),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                          if (!controller.closeFood)
                            if (controller.generalEventModel != null)
                              if (controller.isMineSelected)
                                if (controller.generalEventModel!.status!)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 25, vertical: 3),
                                    child: SizedBox(
                                      width: double.infinity,
                                      height: 40,
                                      child: Container(
                                        decoration: BoxDecoration(
                                            border:
                                                Border.all(color: AppColor.b),
                                            borderRadius:
                                                BorderRadius.circular(20)),
                                        child: ElevatedButton(
                                          style: ButtonStyle(
                                            backgroundColor:
                                                MaterialStateProperty.all(
                                                    Colors.white),
                                          ),
                                          onPressed: controller
                                                      .generalEventModel!
                                                      .status ==
                                                  true
                                              ? () {
                                                  Get.toNamed(
                                                      AppRoutes
                                                          .CatToAddToSupplement,
                                                      arguments: {
                                                        "location_id": controller
                                                                .generalEventModel!
                                                                .location_id ??
                                                            0,
                                                        "orderId":
                                                            controller.orderId,
                                                        "itemType": "food",
                                                        "orderId":
                                                            controller.orderId,
                                                      });
                                                }
                                              : null,
                                          child: Text(
                                            //'add food',
                                            '${controller.ListFoodSupplement.length} ${'Items'.tr}               ${'add food'.tr}                           ',
                                            style: TextStyle(
                                                color: AppColor.b,
                                                fontFamily: 'OleoScript',
                                                fontSize: 18),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                          // if (!controller.closeFood)
                          //   Padding(
                          //     padding: const EdgeInsets.symmetric(
                          //         horizontal: 20, vertical: 5),
                          //     child: GestureDetector(
                          //       onTap: () {},
                          //       child: Container(
                          //           height: 35,
                          //           width: double.infinity,
                          //           padding: EdgeInsets.symmetric(
                          //             vertical: 7,
                          //             horizontal: 15,
                          //           ),
                          //           decoration: BoxDecoration(
                          //             color: AppColor.white,
                          //             borderRadius: BorderRadius.circular(20),
                          //             border: Border.all(
                          //               color: AppColor.b,
                          //             ),
                          //           ),
                          //           child: Text(
                          //             '2 Items                 add food',
                          //             style: TextStyle(
                          //                 fontSize: 17,
                          //                 fontFamily: 'OleoScript',
                          //                 color: AppColor.b),
                          //           )),
                          //     ),
                          //   ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'drink'.tr,
                                  style: TextStyle(
                                      fontFamily: 'OleoScript',
                                      fontSize: 24,
                                      color: Color(0xff595766),

                                      ///color: AppColor.b,
                                      fontWeight: FontWeight.bold
                                      //fontWeight: FontWeight.bold,
                                      ),
                                ),
                                Container(
                                  width: 200,
                                  child: Divider(
                                    thickness: 3,
                                    color: Color(0xffe9e9f0),
                                  ),
                                ),
                                if (controller.generalEventModel != null)
                                  GetBuilder<DetailOFOrderResControllerImpl>(
                                    init: DetailOFOrderResControllerImpl(),

                                    //id: 'food',
                                    builder: (controller) => InkWell(
                                        onTap: () {
                                          controller.toggleCloseDrink();
                                          print(controller.closeDrink);
                                        },
                                        child: controller.closeDrink == false
                                            ? Icon(
                                                Icons.arrow_drop_up_rounded,
                                                size: 40,
                                                color: Color(0xff595766),
                                              )
                                            : Icon(
                                                Icons.arrow_drop_down_rounded,
                                                size: 40,
                                                color: Color(0xff595766),
                                              )),
                                  )
                              ],
                            ),
                          ),
                          GetBuilder<DetailOFOrderResControllerImpl>(
                            //id: 'food',
                            init: DetailOFOrderResControllerImpl(),
                            builder: (controller) {
                              return Column(
                                children: List.generate(
                                  controller.closeDrink
                                      ? controller.closingArray.length
                                      : controller.ListDrinkSupplement.length,
                                  (index) {
                                    var item = controller.closeDrink
                                        ? controller.closingArray[index]
                                        : controller.ListDrinkSupplement[index];
                                    return _buildMenuItemCard(
                                      item,
                                      index,
                                      'drink',
                                      () => controller.removeItemFromSupplement(
                                          item.id ?? 0, 'drink'),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                          if (!controller.closeDrink)
                            if (controller.generalEventModel != null)
                              if (controller.isMineSelected)
                                if (controller.generalEventModel!.status!)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 25, vertical: 3),
                                    child: SizedBox(
                                      height: 40,
                                      width: double.infinity,
                                      child: Container(
                                        decoration: BoxDecoration(
                                            border:
                                                Border.all(color: AppColor.b),
                                            borderRadius:
                                                BorderRadius.circular(20)),
                                        child: ElevatedButton(
                                          style: ButtonStyle(
                                            backgroundColor:
                                                MaterialStateProperty.all(
                                                    Colors.white),
                                          ),
                                          onPressed: controller
                                                      .generalEventModel!
                                                      .status ==
                                                  true
                                              ? () {
                                                  Get.toNamed(
                                                      AppRoutes
                                                          .CatToAddToSupplement,
                                                      arguments: {
                                                        "location_id": controller
                                                                .generalEventModel!
                                                                .location_id ??
                                                            0,
                                                        "orderId":
                                                            controller.orderId,
                                                        "itemType": "drink",
                                                        "orderId":
                                                            controller.orderId,
                                                      });
                                                }
                                              : null,
                                          child: Text(
                                            '${controller.ListDrinkSupplement.length} ${'Items'.tr}              ${"add drink".tr}                           ',
                                            style: TextStyle(
                                                color: AppColor.b,
                                                fontFamily: 'OleoScript',
                                                fontSize: 18),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'accessory '.tr,
                                  style: TextStyle(
                                      fontFamily: 'OleoScript',
                                      fontSize: 24,
                                      color: Color(0xff595766),
                                      fontWeight: FontWeight.bold
                                      //fontWeight: FontWeight.bold,
                                      ),
                                ),
                                Container(
                                  width: 180,
                                  child: Divider(
                                    thickness: 3,
                                    color: Color(0xffe9e9f0),
                                  ),
                                ),
                                GetBuilder<DetailOFOrderResControllerImpl>(
                                  init: DetailOFOrderResControllerImpl(),

                                  //id: 'food',
                                  builder: (controller) => InkWell(
                                      onTap: () {
                                        controller.toggleCloseAccessory();
                                        print(controller.closeAccessory);
                                      },
                                      child: controller.closeAccessory == false
                                          ? Icon(
                                              Icons.arrow_drop_up_rounded,
                                              size: 40,
                                              color: Color(0xff595766),
                                            )
                                          : Icon(
                                              Icons.arrow_drop_down_rounded,
                                              size: 40,
                                              color: Color(0xff595766),
                                            )),
                                )
                              ],
                            ),
                          ),
                          GetBuilder<DetailOFOrderResControllerImpl>(
                            //id: 'food',
                            init: DetailOFOrderResControllerImpl(),
                            builder: (controller) {
                              return Column(
                                children: List.generate(
                                  controller.closeAccessory
                                      ? controller.closingArray.length
                                      : controller
                                          .ListAccessorySupplement.length,
                                  (index) {
                                    var item = controller.closeAccessory
                                        ? controller.closingArray[index]
                                        : controller
                                            .ListAccessorySupplement[index];
                                    return _buildMenuItemCard(
                                      item,
                                      index,
                                      'accessory',
                                      () => controller.removeItemFromSupplement(
                                          item.id ?? 0, 'accessory'),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                          if (!controller.closeAccessory)
                            if (controller.generalEventModel != null)
                              if (controller.isMineSelected)
                                if (controller.generalEventModel!.status!)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 25, vertical: 3),
                                    child: SizedBox(
                                      height: 40,
                                      width: double.infinity,
                                      child: Container(
                                        decoration: BoxDecoration(
                                            border:
                                                Border.all(color: AppColor.b),
                                            borderRadius:
                                                BorderRadius.circular(20)),
                                        child: ElevatedButton(
                                          style: ButtonStyle(
                                            backgroundColor:
                                                MaterialStateProperty.all(
                                                    Colors.white),
                                          ),
                                          onPressed: controller
                                                      .generalEventModel!
                                                      .status ==
                                                  true
                                              ? () {
                                                  Get.toNamed(
                                                      AppRoutes
                                                          .CatToAddToSupplement,
                                                      arguments: {
                                                        "location_id": controller
                                                                .generalEventModel!
                                                                .location_id ??
                                                            0,
                                                        "orderId":
                                                            controller.orderId,
                                                        "itemType": "accessory",
                                                        "orderId":
                                                            controller.orderId,
                                                      });
                                                }
                                              : null,
                                          child: Text(
                                            '${controller.ListAccessorySupplement.length} ${"Items".tr}               ${"add accessory".tr}                           ',
                                            style: TextStyle(
                                                color: AppColor.b,
                                                fontFamily: 'OleoScript',
                                                fontSize: 18),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                          SizedBox(
                            height: 20,
                          ),
                          Divider(
                            thickness: 7,
                            color: Colors.grey[200],
                          ),
                          if (controller.billModel != null)
                            if (controller.isMineSelected)
                              Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Bill'.tr,
                                          style: TextStyle(
                                            fontFamily: 'OleoScript',
                                            fontSize: 35,
                                            color: AppColor
                                                .b, // Replace with your AppColor.b
                                          ),
                                        ),
                                        SizedBox(height: 10),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 7),
                                          child: Table(
                                            border: TableBorder.all(
                                                color: Colors.grey),
                                            children: [
                                              TableRow(
                                                children: [
                                                  _buildTableCell(
                                                      'food'.tr,
                                                      controller.billModel!
                                                              .food ??
                                                          ''),
                                                  _buildTableCell(
                                                      'drinks'.tr,
                                                      controller.billModel!
                                                              .drinks ??
                                                          ''),
                                                  _buildTableCell(
                                                      'accessory'.tr,
                                                      controller.billModel!
                                                              .accessories ??
                                                          ''),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        //SizedBox(height: 10),
                                        _buildPriceRow(
                                            'Reserv price'.tr,
                                            controller.billModel!
                                                    .reservationPrice ??
                                                ''),

                                        _buildPriceRow(
                                            'Reconstruction tax'.tr,
                                            controller.billModel!
                                                    .reconstructionTax ??
                                                ''),
                                        //Divider(),

                                        _buildPriceRow(
                                            'Total price'.tr,
                                            controller.billModel!.totalPrice ??
                                                '',
                                            isTotal: true),
                                        Divider(),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Icon(
                                                    Icons.warning_amber,
                                                    color: Color(0xffdd6a6a),
                                                  ),
                                                  SizedBox(
                                                    width: 4,
                                                  ),
                                                  Expanded(
                                                    child: RichText(
                                                      text: TextSpan(
                                                        style: TextStyle(
                                                          fontFamily:
                                                              'OleoScript',
                                                          fontSize: 14,
                                                          color: Colors.grey,
                                                        ),
                                                        children: <TextSpan>[
                                                          TextSpan(
                                                              text: 'New '.tr),
                                                          TextSpan(
                                                            text: 'QR',
                                                            style: TextStyle(
                                                                color: Color(
                                                                    0xffdd6a6a)),
                                                          ),
                                                          TextSpan(
                                                              text:
                                                                  ' generation when adjusting on booking needs to update the interface by going out and returning them again.'
                                                                      .tr),
                                                        ],
                                                      ),
                                                    ),
                                                  ),

                                                  //SizedBox(width: 1,)
                                                ],
                                              ),
                                              SizedBox(
                                                height: 5,
                                              ),
                                              GestureDetector(
                                                onTap: () {
                                                  controller.generatePDFFile();
                                                },
                                                child: Container(
                                                  height: 26,
                                                  width: 150,
                                                  padding: EdgeInsets.symmetric(
                                                      //vertical: 7,
                                                      //horizontal: 15,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: Colors
                                                        .white, // Replace with AppColor.white
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                    border: Border.all(
                                                        color: AppColor.b),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      'Generate a PDF file'.tr,
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          fontFamily:
                                                              'OleoScript',
                                                          color: AppColor.b),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          width: 6,
                                        ),
                                        if (controller.QRImage != '')
                                          Image.network(
                                            controller.QRImage,
                                            //scale: 1,
                                            height: 140,
                                            width: 140,
                                          )
                                        // Image.asset(
                                        //   'assets/image/QRCode.png',
                                        //   height: 140,
                                        //   width: 140,
                                        // )
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  if (controller.generalEventModel != null)
                                    if (controller.generalEventModel!.status!)
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20, vertical: 10),
                                        child: GestureDetector(
                                          onTap: controller.generalEventModel!
                                                      .status !=
                                                  false
                                              ? () {
                                                  print(controller
                                                      .generalEventModel!
                                                      .status);
                                                  controller.deleteEvent();
                                                }
                                              : null,
                                          child: Container(
                                            //height: 30,
                                            //width: 150,
                                            padding: EdgeInsets.symmetric(
                                              vertical: 3,
                                              horizontal: 15,
                                            ),
                                            decoration: BoxDecoration(
                                              color: AppColor.b,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                              border:
                                                  Border.all(color: AppColor.b),
                                            ),
                                            child: Center(
                                              child: Text(
                                                'Delete Reservation'.tr,
                                                style: TextStyle(
                                                    fontSize: 22,
                                                    fontFamily: 'OleoScript',
                                                    color: AppColor.white),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                ],
                              ),
                          if (controller.generalEventModel != null)
                            if (!controller.isMineSelected)
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 10),
                                child: GestureDetector(
                                  onTap: controller.generalEventModel!.status !=
                                          false
                                      ? () {
                                          print(controller
                                              .generalEventModel!.status);
                                          controller.joinPublicEvent();
                                        }
                                      : null,
                                  child: Container(
                                    //height: 30,
                                    //width: 150,
                                    padding: EdgeInsets.symmetric(
                                      vertical: 3,
                                      horizontal: 15,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColor.b,
                                      borderRadius: BorderRadius.circular(20),
                                      border: Border.all(color: AppColor.b),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Join the Event'.tr,
                                        style: TextStyle(
                                            fontSize: 22,
                                            fontFamily: 'OleoScript',
                                            color: AppColor.white),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          )
        ]),
      ),
    ));
  }

  Widget dateStatStarEndColumn(Icon icon, String desc, String status) {
    return Column(
      children: [
        icon,
        // Icon(
        //   icon,
        //   //Icons.calendar_month_outlined,
        //   size: 29,
        //   color: Color(0xff0d95d3),
        // ),
        SizedBox(height: 10),
        Text(
          desc,
          //'12-4-2024',
          //"Damascus",
          style: TextStyle(
            fontFamily: 'OleoScript',
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
        Text(
          status,
          //'Date :',
          //"Damascus",
          style: TextStyle(
            fontFamily: 'OleoScript',
            fontSize: 14,
            color: Color(0xff48485c),
          ),
        ),
      ],
    );
  }

  TableCell _buildTableCell(String title, String price) {
    return TableCell(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontFamily: 'OleoScript',
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              price,
              style: TextStyle(
                fontFamily: 'OleoScript',
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding _buildPriceRow(String label, String amount, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            height: 30,
            child: VerticalDivider(),
          ),
          Text(
            label,
            style: TextStyle(
              fontFamily: 'OleoScript',
              fontSize: 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.green : Colors.black,
            ),
          ),
          SizedBox(
            width: 40,
          ),
          Text(
            amount,
            style: TextStyle(
              fontFamily: 'OleoScript',
              fontSize: 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.green : Colors.black,
            ),
          ),
          Container(
            height: 30,
            child: VerticalDivider(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItemCard(
      SupplementsModel item, int index, String type, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GetBuilder<DetailOFOrderResControllerImpl>(
        builder: (controller) => Column(
          children: [
            Column(
              //crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name ?? 'no name',
                            style: TextStyle(
                              fontFamily: 'OleoScript',
                              fontSize: 17.0,
                              color: AppColor.b,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '📄 ${item.description}',
                            style: TextStyle(
                              fontSize: 11.0,
                              fontFamily: 'OleoScript',
                              color: Color(0xffadadad),
                            ),
                          ),
                          const SizedBox(height: 4),
                          if (item.countryOfOrigin != null)
                            Text(
                              "🌏 origin: ${item.countryOfOrigin}",
                              style: TextStyle(
                                fontSize: 11.0,
                                fontFamily: 'OleoScript',
                                color: Color(0xffadadad),
                              ),
                            ),
                            SizedBox(height: 8),

                          if (controller.isMineSelected)
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  //if(controller.SupplementsModel!=null)
                                  if(controller.generalEventModel!=null)
                                  InkWell(
                                    onTap:
                                        controller.generalEventModel!.status ==
                                                true
                                            ? onTap
                                            : null,
                                    child: Container(
                                      height: 24,
                                      width: 110,
                                      decoration: BoxDecoration(
                                        color: Color(0xffd56c6a),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Center(
                                        child: Text(
                                          'Delete ${item.total_price ?? 0} ',
                                          style: TextStyle(
                                            fontFamily: 'OleoScript',
                                            fontSize: 9,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Container(
                                  //   height: 22,
                                  //   child: ElevatedButton(
                                  //     onPressed:
                                  //         controller.generalEventModel!.status == true
                                  //             ? onTap
                                  //             : null,
                                  //     style: ElevatedButton.styleFrom(
                                  //       primary: Color(0xffd56c6a),
                                  //       shape: RoundedRectangleBorder(
                                  //         borderRadius: BorderRadius.circular(16),
                                  //       ),
                                  //     ),
                                  //     child: Text(
                                  //       //'Delete item       ${item.price!} ',
                                  //       'Delete item       ${item.price ?? 0} ',
                                  //       style: TextStyle(
                                  //         fontFamily: 'OleoScript',
                                  //         fontSize: 11,
                                  //         color: Colors.white,
                                  //       ),
                                  //     ),
                                  //   ),
                                  // ),
                                  // SizedBox(
                                  //   width: 28,
                                  // ),
                                  SizedBox(width: 8,),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Row(
                                      children: [
                                        if(controller.generalEventModel!=null)
                                        GestureDetector(
                                          onTap: controller.generalEventModel!
                                                      .status ==
                                                  true
                                              ? () {
                                                  if (type == 'food') {
                                                    Get.find<
                                                            DetailOFOrderResControllerImpl>()
                                                        .decrementFoodQuantity(
                                                            index, 'food');
                                                  } else if (type == 'drink') {
                                                    Get.find<
                                                            DetailOFOrderResControllerImpl>()
                                                        .decrementDrinkQuantity(
                                                            index, 'drink');
                                                  } else if (type ==
                                                      'accessory') {
                                                    Get.find<
                                                            DetailOFOrderResControllerImpl>()
                                                        .decrementAccessoryQuantity(
                                                            index, 'accessory');
                                                  }
                                                }
                                              : null,
                                          child: Text(
                                            '-',
                                            style: TextStyle(
                                              fontSize: 20.0,
                                              fontWeight: FontWeight.bold,
                                              color: AppColor.b,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 20),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(top: 4),
                                          child: Text(
                                            '${item.quantity}',
                                            style: TextStyle(
                                              fontSize: 18.0,
                                              fontFamily: 'OleoScript',
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 20),
                                        if(controller.generalEventModel!=null)
                                        GestureDetector(
                                          onTap: controller.generalEventModel!
                                                      .status ==
                                                  true
                                              ? () {
                                                  if (type == 'food') {
                                                    Get.find<
                                                            DetailOFOrderResControllerImpl>()
                                                        .incrementFoodQuantity(
                                                            index, 'food');
                                                  } else if (type == 'drink') {
                                                    Get.find<
                                                            DetailOFOrderResControllerImpl>()
                                                        .incrementDrinkQuantity(
                                                            index, 'drink');
                                                  } else if (type ==
                                                      'accessory') {
                                                    Get.find<
                                                            DetailOFOrderResControllerImpl>()
                                                        .incrementAccessoryQuantity(
                                                            index, 'accessory');
                                                  }
                                                }
                                              : null,
                                          child: Text(
                                            '+',
                                            style: TextStyle(
                                              fontSize: 20.0,
                                              fontWeight: FontWeight.bold,
                                              color: AppColor.b,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          // const SizedBox(height: 4),
                          // Text(
                          //   "Quantity : ${item.quantity}",
                          //   style: TextStyle(
                          //     fontSize: 11.0,
                          //     fontFamily: 'OleoScript',
                          //     color: Color(0xffadadad),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                                    SizedBox(width: 8), // Add space between text and image

                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            item.picture!,
                            height: 115.0,
                            width: 140.0,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Divider(
              thickness: 0.5,
              color: Colors.black38,
            ),
          ],
        ),
      ),
    );
  }

  Duration parseDuration(String days, String time) {
    int daysInt = int.tryParse(days) ?? 0;
    List<String> timeParts = time.split(':');
    int hours = int.tryParse(timeParts[0]) ?? 0;
    int minutes = int.tryParse(timeParts[1]) ?? 0;
    return Duration(days: daysInt, hours: hours, minutes: minutes);
  }
}
