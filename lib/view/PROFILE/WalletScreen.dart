// // ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

// import 'package:event_management/class/statusRequist.dart';
// import 'package:event_management/constatn/app_color.dart';
// import 'package:event_management/controller/PROFILECONTROLLER/WalletController.dart';
// import 'package:event_management/model/forSETTINGS/WalletModel.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class WalletScreen extends StatelessWidget {
//    WalletScreen({super.key});
//   WalletControllerImpl controller = Get.put(WalletControllerImpl());

//   @override
//   Widget build(BuildContext context) {
//     return Stack(
//       children: [
//         Container(
//           width: double.infinity,
//           color: Colors.white,
//           height: 420,
//           child: SingleChildScrollView(
//             child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//               Padding(
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//                 child: Text(
//                   "Wallet Data",
//                   style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 18,
//                       fontFamily: 'OleoScript',
//                       color: AppColor.profileText),
//                 ),
//               ),

//               GetBuilder<WalletControllerImpl>(
//               id: 'CartList',
//               builder: (controller) {
//                 if (controller.statusRequest == StatusRequest.loading) {
//                   return Center(child: CircularProgressIndicator());
//                 } else if (controller.statusRequest == StatusRequest.success) {
//                   return ListView.builder(
//                     padding: const EdgeInsets.all(8),
//                     itemCount: controller.walletList.length,
//                     itemBuilder: (context, index) {
//                       return BuildWallet(
//                           controller.walletList[index], index);
//                     },
//                   );
//                 } else {
//                   return Center(child: Image.asset('assets/image/nodata.jpg'));
//                 }
//               },
//             ),
//               // BuildWallet('124354545', '3 sec'),
//               // BuildWallet('124354545', '3 sec'),
//               // BuildWallet('124354545', '3 sec'),
//               // BuildWallet('124354545', '3 sec'),
//               // BuildWallet('124354545', '3 sec'),
//               // BuildWallet('124354545', '3 sec'),
//               // BuildWallet('124354545', '3 sec'),
//               // BuildWallet('124354545', '3 sec'),
//               // BuildWallet('124354545', '3 sec'),
//             ]),
//           ),
//         ),
//         GetBuilder<WalletControllerImpl>(builder: (controller)=>Positioned(
//               bottom: 1,
//               left: 1,
//             right: 1,
//               child: Container(
//                 width: double.infinity,
//                 color: Colors.white,
//                 height: 60,
//                 child: Padding(
//                   padding: const EdgeInsets.all(12.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text('Your Balance',style: TextStyle(
//                         color: Color(0xff4d4c54),
//                         fontSize: 20,
//                         //fontWeight: FontWeight.bold
//                       ),),
//                       Text('${controller.balance}',
//                       style: TextStyle(
//                         color: Color(0xff4d4c54),
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold
//                       ),),
//                     ],
//                   ),
//                 ),
//               ),
//             ))
//       ],
//     );
//   }

//   Widget BuildWallet(WalletModel item , int index) {
//     return Container(
//       width: double.infinity,
//       color: Colors.white,
//       child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//           child: Container(
//             height: 80,
//             width: double.infinity,
//             decoration: BoxDecoration(
//                 color: Color(0xffe3e3e3),
//                 borderRadius: BorderRadius.circular(400)),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Image.asset(
//                     'assets/icon/Group.png',
//                     height: 60,
//                   ),
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Row(
//                       children: [
//                         Text(
//                           'Shipping amount : ',
//                           style: TextStyle(
//                               color: Color(0xff474457),
//                               fontFamily: 'OleoScript',
//                               fontSize: 16),
//                         ),
//                         Text(
//                           //'$valueOfShipping',
//                           item.amount?? 'no amoun',
//                           style: TextStyle(
//                               color: Colors.grey,
//                               fontFamily: 'OleoScript',
//                               fontSize: 16),
//                         ),
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         Text(
//                           'Date : ',
//                           style: TextStyle(
//                               color: Color(0xff474457),
//                               fontFamily: 'OleoScript',
//                               fontSize: 16),
//                         ),
//                         Text(
//                           //'$Date',
//                           item.date ??'no date',
//                           style: TextStyle(
//                               color: Colors.grey,
//                               fontFamily: 'OleoScript',
//                               fontSize: 16),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         )
//       ]),
//     );
//   }
// }


// ignore_for_file: prefer_const_constructors

import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/PROFILECONTROLLER/WalletController.dart';
import 'package:event_management/model/forSETTINGS/WalletModel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WalletScreen extends StatelessWidget {
  WalletScreen({super.key});
  WalletControllerImpl controller = Get.put(WalletControllerImpl());

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          color: Colors.white,
          height: 420,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Text(
                  "Wallet Data",
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      fontFamily: 'OleoScript',
                      color: AppColor.profileText),
                ),
              ),
              Expanded(
                child: GetBuilder<WalletControllerImpl>(
                  id: 'CartList',
                  builder: (controller) {
                    if (controller.statusRequest == StatusRequest.loading) {
                      return Center(child: CircularProgressIndicator());
                    } else if (controller.statusRequest == StatusRequest.success) {
                      return ListView.builder(
                        padding: const EdgeInsets.all(8),
                        itemCount: controller.walletList.length,
                        itemBuilder: (context, index) {
                          return BuildWallet(controller.walletList[index], index);
                        },
                      );
                    } else {
                      return Center(child: Image.asset('assets/image/nodata.jpg'));
                    }
                  },
                ),
              ),
            ],
          ),
        ),
        GetBuilder<WalletControllerImpl>(
          builder: (controller) => Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              width: double.infinity,
              color: Colors.white,
              height: 60,
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Your Balance',
                      style: TextStyle(
                        color: Color(0xff4d4c54),
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      controller.balance.isEmpty ? 'No Balance' : controller.balance,
                      style: TextStyle(
                          color: Color(0xff4d4c54),
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget BuildWallet(WalletModel item, int index) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Container(
            height: 75,
            width: double.infinity,
            decoration: BoxDecoration(
                color: Color(0xffe3e3e3),
                borderRadius: BorderRadius.circular(45)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(
                    'assets/icon/Group.png',
                    height: 60,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Shipping amount : ',
                          style: TextStyle(
                              color: Color(0xff474457),
                              fontFamily: 'OleoScript',
                              fontSize: 16),
                        ),
                        Text(
                          item.amount ?? 'no amount',
                          style: TextStyle(
                              color: Colors.grey,
                              fontFamily: 'OleoScript',
                              fontSize: 16),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'Date : ',
                          style: TextStyle(
                              color: Color(0xff474457),
                              fontFamily: 'OleoScript',
                              fontSize: 16),
                        ),
                        Text(
                          item.date ?? 'no date',
                          style: TextStyle(
                              color: Colors.grey,
                              fontFamily: 'OleoScript',
                              fontSize: 16),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        )
      ]),
    );
  }
}

