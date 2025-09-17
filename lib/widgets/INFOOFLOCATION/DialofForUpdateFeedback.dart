//  ignore_for_file: prefer_const_constructors, unused_import, file_names

import 'package:event_management/constatn/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

import '../../controller/homeControllers/locationsController/InfoOfLocaController.dart';

void UpdateFeedbackDialog(BuildContext context) {
  double rrating = 500;
  Get.defaultDialog(
    //dialog(
    //AlertDialog(
    //scrollable: T,
    //title: Text('All Comments'),
    title: 'Update Your Reviews',
    titleStyle: TextStyle(
      fontSize: MediaQuery.of(context).size.width *
          0.08, // Responsive font size      //fontWeight: FontWeight.bold,
      color: AppColor.b,
      fontWeight: FontWeight.bold,
      fontFamily: 'OleoScript', // Use a cursive font
    ),
    content: Container(
      width: double.maxFinite,
      //height: 220,
      child: GetBuilder<InfoOfLocationControllerImp>(
        init: InfoOfLocationControllerImp(),
        builder: (controller) =>
            // controller.ListOfAllComments.isEmpty
            //     ? Center(
            //         child: Image.asset(
            //         "assets/image/nodata.jpg",
            //         height: 200,
            //       ))
            //     //Center(child: Image.asset("assets/image/emptydata.jpg" ,height: 200,))
            //     :
            Column(
          //mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 10),
            //   child: Text(
            //     'Update Your Reviews',
            //     style: TextStyle(
            //       fontSize: 30,
            //       fontWeight: FontWeight.bold,
            //       color: AppColor.b,
            //       fontFamily: 'OleoScript', // Use a cursive font
            //     ),
            //   ),
            // ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'Rate :',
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
              itemSize: 40,
              itemPadding: EdgeInsets.symmetric(horizontal: 3.0),
              onRatingUpdate: (rating) {
                rrating = rating;
                print(rating);
              },
            ),
            //Text('${controller.yourRating}'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'Comment :',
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
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    child: Container(
                      height: 45,
                      child: TextFormField(
                        controller: controller.yourComment,
                        //validator: validPassword,
                        //obscureText: controller.isshowPassword,
                        decoration: InputDecoration(
                          hintText: 'Update your comment...',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 15,
                          ),
                          //hintStyle: TextStyle(),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                              width: 2,
                              color: AppColor.borderTextForm,
                              style: BorderStyle.solid,
                            ),
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                              width: 2,
                              color: Colors.grey,
                              style: BorderStyle.solid,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(
                              width: 2,
                              color: Colors.grey,
                              style: BorderStyle.solid,
                            ),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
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
                        controller.yourRating = rrating;
                        print(controller.yourComment);
                        print('yourRating ${controller.yourRating}');
                        controller.setUpdateCommentAndRate();
                      },
                      child: Padding(
                        padding: EdgeInsets.only(right: 9),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 8,
                            horizontal: 15,
                          ),
                          decoration: BoxDecoration(
                            //color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: AppColor.b, width: 2),
                          ),
                          child: Text(
                            'send',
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
      ),
    ),

    // actions: <Widget>[
    //   TextButton(
    //     child: Text('Close'),
    //     onPressed: () {
    //       Get.back();
    //     },
    //   ),
    // ],

    /// ),
  );
}

Widget buildRowForCommentindialog(
    String img, String name, String comment, double rating, String date) {
  return Card(
    elevation: 3,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 5),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.asset(
                img,
                height: 75,
                width: 75,
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.black,
                    fontFamily: 'OleoScript',
                  ),
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  comment,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.black,
                    fontFamily: 'Poppins-Light',
                  ),
                  maxLines: 2, // Limit the number of lines
                  overflow: TextOverflow.ellipsis, // Overflow handling
                ),
                SizedBox(
                  width: 7,
                ),
                RatingBarIndicator(
                  rating: (rating).toDouble(),
                  itemBuilder: (context, index) => Icon(
                    Icons.star_rounded,
                    color: Color(0xffe2d30c),
                  ),
                  itemCount: 5,
                  itemSize: 20.0,
                  direction: Axis.horizontal,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  date,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontFamily: 'OleoScript',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
