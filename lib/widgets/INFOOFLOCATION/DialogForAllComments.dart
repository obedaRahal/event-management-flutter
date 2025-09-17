//  ignore_for_file: prefer_const_constructors, unused_import, file_names, sized_box_for_whitespace

import 'package:event_management/constatn/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

import '../../controller/homeControllers/locationsController/InfoOfLocaController.dart';

void showAllCommentsDialog(BuildContext context) {
  Get.defaultDialog(
    //dialog(
    //AlertDialog(
    //scrollable: T,
    //title: Text('All Comments'),
    title: 'All comments'.tr,
    titleStyle: TextStyle(
 fontSize: MediaQuery.of(context).size.width * 0.08, // Responsive font size      //fontWeight: FontWeight.bold,
      color: AppColor.b,
      fontFamily: 'OleoScript', // Use a cursive font
    ),
    content: Container(
      width: double.maxFinite,
      //height: 420,
      child:GetBuilder<InfoOfLocationControllerImp>(
                  init: InfoOfLocationControllerImp(),
                  builder: (controller) =>
                   controller.ListOfAllComments.isEmpty ?
                  //Center(child: Image.asset("assets/image/nodata.jpg" ,height: 200,))
                  //Center(child: Image.asset("assets/image/emptydata.jpg" ,height: 200,))
                  Center(child: Text(''),)
                  : ListView.builder(
            shrinkWrap: true,
            itemCount: controller.ListOfAllComments.length,
            itemBuilder: (context, index) {
              final comment = controller.ListOfAllComments[index];
              return buildRowForCommentindialog(
                // Replace the image path with actual profile image if available
                //'assets/image/male.png',
                comment.profilePicture ?? 'assets/image/male.png',
                //'obeda alrahal xbxvbcvc d',
                comment.name ?? '',
                //'good place for every thing lffxmdk xj;ffd;fh dfv',
                comment.comment ?? '',
                comment.rate?.toDouble() ?? 0,
                comment.date ?? '',
              );
            },
          ),
        ),),
      
    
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
      padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 5),
            child: ClipRRect(
  
              borderRadius: BorderRadius.circular(100),
              child: Image.network(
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
               SizedBox(width: 5,),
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
                 SizedBox(width: 7,),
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
                 SizedBox(width: 5,),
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


// import 'package:event_management/constatn/app_color.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:get/get.dart';

// import '../controller/homeControllers/locationsController/InfoOfLocaController.dart';

// void showAllCommentsDialog(BuildContext context) {
//   Get.defaultDialog(
//     title: 'All comments',
//     titleStyle: TextStyle(
//       fontSize: 30,
//       color: AppColor.b, // Example color, replace with your color
//       fontFamily: 'OleoScript', // Use a cursive font
//     ),
//     content: Container(
//       width: double.maxFinite,
//       height: 400,
//       child: GetBuilder<InfoOfLocationControllerImp>(
//         builder: (controller) {
//           return GridView.builder(
//             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               mainAxisExtent: 210,
//               crossAxisCount: 1, // Adjust the number of columns as needed
//               mainAxisSpacing: 1.0,
//               crossAxisSpacing: 1.0,
//               childAspectRatio: 1.2, // Adjust the aspect ratio as needed
//             ),
//             itemCount: controller.ListOfAllComments.length,
//             itemBuilder: (context, index) {
//               final comment = controller.ListOfAllComments[index];
//               return buildRowForCommentindialog(
//                 'assets/image/obeda.JPG',
//                 //'obaid ellah alrifaii',
//                 comment.name ?? '',
//                 'shlskghslkdhslkfhslkd sghslkghslkghskl',
//                 //comment.comment ?? '',
//                 comment.rate?.toDouble() ?? 0,
//                 comment.date ?? '',
//               );
//             },
//           );
//         },
//       ),
//     ),
//     actions: <Widget>[
//       TextButton(
//         child: Text('Close'),
//         onPressed: () {
//           Get.back();
//         },
//       ),
//     ],
//   );
// }

// Widget buildRowForCommentindialog(
//     String img, String name, String comment, double rating, String date) {
//   return Card(
//     color: Colors.white,
//     elevation: 5,
//     child: Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(100),
//                 child: Image.asset(
//                   img,
//                   height: 100,
//                   width: 100,
//                 ),
//               ),
//               SizedBox(
//                 width: 5,
//               ),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       name,
//                       style: TextStyle(
//                         fontSize: 20,
//                         color: Colors.black,
//                         fontFamily: 'OleoScript',
//                       ),
//                       maxLines: 2, // Limit the number of lines
//                       overflow: TextOverflow.ellipsis, // Overflow handling
//                     ),
//                     SizedBox(height: 4),
//                     Text(
//                       date,
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.grey[600],
//                         fontFamily: 'OleoScript',
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(height: 8),
//           Text(
//             comment,
//             style: TextStyle(
//               fontSize: 15,
//               color: Colors.black,
//               fontFamily: 'Poppins-Light',
//             ),
//             maxLines: 2, // Limit the number of lines to avoid overflow
//             overflow: TextOverflow.ellipsis,
//           ),
//           SizedBox(height: 8),
//           RatingBarIndicator(
//             rating: rating,
//             itemBuilder: (context, index) => Icon(
//               Icons.star_rounded,
//               color: Color(0xffe2d30c),
//             ),
//             itemCount: 5,
//             itemSize: 18.0,
//             direction: Axis.horizontal,
//           ),
//           SizedBox(height: 4),
//         ],
//       ),
//     ),
//   );
// }




// import 'package:event_management/constatn/app_color.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_rating_bar/flutter_rating_bar.dart';
// import 'package:get/get.dart';

// import '../controller/homeControllers/locationsController/InfoOfLocaController.dart';

// void showAllCommentsDialog(BuildContext context) {
//   Get.defaultDialog(
//     title: 'All comments',
//     titleStyle: TextStyle(
//       fontSize: 30,
//       color: AppColor.b, // Example color, replace with your color
//       fontFamily: 'OleoScript', // Use a cursive font
//     ),
//     content: Container(
//       width: double.maxFinite,
//       height: 400,
//       child: GetBuilder<InfoOfLocationControllerImp>(
//         builder: (controller) {
//           return GridView.builder(
//             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               mainAxisExtent: 340,
//               crossAxisCount: 2, // Adjust the number of columns as needed
//               mainAxisSpacing: 1.0,
//               crossAxisSpacing: 1.0,
//               childAspectRatio: 1.2, // Adjust the aspect ratio as needed
//             ),
//             itemCount: controller.ListOfAllComments.length,
//             itemBuilder: (context, index) {
//               final comment = controller.ListOfAllComments[index];
//               return buildRowForCommentindialog(
//                 'assets/image/obeda.JPG',
//               //'obaid ellah alrifaii',
//                 comment.name ?? '',
//                 //'shlskghslkdhslkfhslkd sghslkghslkg sdsdsd hskl',
//                 comment.comment ?? '',
//                 comment.rate?.toDouble() ?? 0,
//                 comment.date ?? '',
//               );
//             },
//           );
//         },
//       ),
//     ),
//     actions: <Widget>[
//       TextButton(
//         child: Text('Close'),
//         onPressed: () {
//           Get.back();
//         },
//       ),
//     ],
//   );
// }

// Widget buildRowForCommentindialog(
//     String img, String name, String comment, double rating, String date) {
//   return Card(
//     color: Colors.white,
//     elevation: 5,
//     child: Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ClipRRect(
//             borderRadius: BorderRadius.circular(100),
//             child: Image.asset(
//               img,
//               height: 100,
//               width: double.infinity,
//             ),
//           ),
//           SizedBox(
//             width: 5,
//           ),
//           Text(
//             name,
//             style: TextStyle(
//               fontSize: 20,
//               color: Colors.black,
//               fontFamily: 'OleoScript',
//             ),
//             maxLines: 2, // Limit the number of lines
//             overflow: TextOverflow.ellipsis, // Overflow handling
//           ),
//           SizedBox(height: 4),
          
//           SizedBox(height: 8),
//           Text(
//             comment,
//             style: TextStyle(
//               fontSize: 15,
//               color: Colors.black,
//               fontFamily: 'Poppins-Light',
//             ),
//             maxLines: 4, // Limit the number of lines to avoid overflow
//             overflow: TextOverflow.ellipsis,
//           ),
//           SizedBox(height: 8),
//           RatingBarIndicator(
//             rating: rating,
//             itemBuilder: (context, index) => Icon(
//               Icons.star_rounded,
//               color: Color(0xffe2d30c),
//             ),
//             itemCount: 5,
//             itemSize: 18.0,
//             direction: Axis.horizontal,
//           ),
//           SizedBox(height: 4),
//           Text(
//             date,
//             style: TextStyle(
//               fontSize: 12,
//               color: Colors.grey[600],
//               fontFamily: 'OleoScript',
//             ),
//           ),
//         ],
//       ),
//     ),
//   );
// }
