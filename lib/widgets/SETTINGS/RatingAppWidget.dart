// ignore_for_file: prefer_const_constructors, sized_box_for_whitespace

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/SETTINGS/RatingAppController.dart';
import 'package:event_management/widgets/INFOOFLOCATION/DialofForUpdateFeedback.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class RatingAppWidget extends StatelessWidget {
  RatingAppWidget({super.key});
  RatingAppControllerImpl controller = Get.put(RatingAppControllerImpl());

  @override
  Widget build(BuildContext context) {
    double rate = 0;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Back Arrow and Title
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
                  '    ${"Rate app".tr}'.tr,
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Rate'.tr,
                      style: TextStyle(
                        fontFamily: 'OleoScript',
                        fontSize: 33,
                        fontWeight: FontWeight.bold,
                        color: AppColor.b,
                      ),
                    ),
                  ),

                  // GestureDetector(
                  //   onTap: () {
                  //     //controller.yourRating = rating;
                  //     print("update ");
                  //     //UpdateFeedbackDialog(context);
                  //     //print(controller.DoIGiveOpinion);
                  //     //UpdateFeedbackDialog(context);
                  //     //print('yourRating ${controller.yourRating}');
                  //     //controller.setCommentAndRate();
                  //   },
                  //   child: Container(
                  //     padding: EdgeInsets.symmetric(
                  //       vertical: 3,
                  //       horizontal: 15,
                  //     ),
                  //     decoration: BoxDecoration(
                  //       color: Colors.white,
                  //       borderRadius: BorderRadius.circular(30),
                  //       border: Border.all(color: AppColor.b, width: 1),
                  //     ),
                  //     child: Text(
                  //       'Update'.tr,
                  //       style: TextStyle(
                  //         fontSize: 16,
                  //         fontFamily: 'OleoScript',
                  //         color: AppColor.b,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  //if (controller.ratingUser != 0)
                    GetBuilder<RatingAppControllerImpl>(
                        builder: (controller) => IconButton(
                            onPressed: controller.userRatingModel?.rate != 0
                                ? () {
                                    print('delete');
                                    controller.DellFeed(controller.userRatingModel!.id??0);
                                  }
                                : null,
                            icon:
                                //
                                FaIcon(
                              FontAwesomeIcons.solidTrashCan,
                              color: controller.userRatingModel?.rate != 0
                                  ? Colors.red
                                  : Colors.grey,
                            )))
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Subtitle: "Dear user, rate your experience..."
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '${'Dear user, rate your experience'.tr}\n${'within our application'.tr}',
                  style: TextStyle(
                    fontFamily: 'OleoScript',
                    fontSize: 26,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 46),
            // controller.userRatingModel == null
            //     ? CircularProgressIndicator() // or any placeholder
            //     :
            GetBuilder<RatingAppControllerImpl>(builder: (controller)=>RatingBar(
              maxRating: 5,
              initialRating: controller.userRatingModel?.rate ?? 0,
              allowHalfRating: true,
              updateOnDrag: true,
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
              itemPadding: EdgeInsets.only(right: 5.0),
              onRatingUpdate: (rating) {
                controller.ratingUser = rating;

                print(rating);
                print("ratingUser ${controller.ratingUser}");
                print("rate at ratingwidget ${rate}");
              },
            ),),

            // Stars Row
            //if(rate!=0)
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 10),
            //   child: RatingBarIndicator(
            //     rating: 3,
            //     //rating: controller.showUserFeedbackModel?.rate ?? 0,
            //     itemBuilder: (context, index) => Icon(
            //       Icons.star_rounded,
            //       color: Color(0xffe2d30c),
            //     ),
            //     itemCount: 5,
            //     itemSize: 50.0,
            //     itemPadding: EdgeInsets.only(right: 5),
            //     direction: Axis.horizontal,
            //     // unratedColor:  Color.fromARGB(255, 152, 149, 114),
            //   ),
            // ),
            const SizedBox(height: 84),

            // Submit Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Handle submit action
                    //controller.updateUserRate(rate);
                    //controller.updateUserRate(controller.ratingUser);
                    //print(controller.userRatingModel!.rate);
                    controller.upDateRate(controller.ratingUser);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.b,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 50, vertical: 16),
                  ),
                  child: Text(
                    'Submit'.tr,
                    style: TextStyle(
                      fontFamily: 'OleoScript',
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
