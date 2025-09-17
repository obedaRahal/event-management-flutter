// ignore_for_file: prefer_const_constructors, file_names, sized_box_for_whitespace, prefer_interpolation_to_compose_strings, avoid_print

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/OrderRESERV/AddToSupplementController.dart';
import 'package:event_management/model/RESERVATION/FoDrAcByItemModel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

class AddToSupplementScreen extends StatelessWidget {
  final AddToSupplementControllerImpl controller =
      Get.put(AddToSupplementControllerImpl());
  AddToSupplementScreen({super.key});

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
        title: Center(
          child: Text(
            "${"Add".tr} ${controller.itemType.tr}         ",
            style: TextStyle(
              color: AppColor.title,
              fontSize: 24,
              fontFamily: 'Poppins-SemiBold',
            ),
          ),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              "Sort By Price...".tr,
              style: TextStyle(fontSize: 20, color: AppColor.a),
            ),
          ),
          SizedBox(
            height: 6,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GetBuilder<AddToSupplementControllerImpl>(
                //id: 'priceIndex',
                builder: (controller) => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        controller.changeSelectedPriceIndex(1);
                        controller.AllOrPrice = -1;
                        controller.onInit();
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: controller.selectedPriceIndex == 1
                              ? AppColor.b
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(11),
                          border: Border.all(
                            color: controller.selectedPriceIndex == 1
                                ? Colors.transparent
                                : AppColor.b,
                          ),
                        ),
                        child: Text(
                          "all".tr,
                          style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'Poppins-Light',
                            color: controller.selectedPriceIndex == 1
                                ? Colors.white
                                : AppColor.b,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    GestureDetector(
                      onTap: () {
                        controller.changeSelectedPriceIndex(2);
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 12,
                        ),
                        decoration: BoxDecoration(
                          color: controller.selectedPriceIndex == 2
                              ? AppColor.b
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(11),
                          border: Border.all(
                            color: controller.selectedPriceIndex == 2
                                ? Colors.transparent
                                : AppColor.b,
                          ),
                        ),
                        child: Text(
                          "price".tr,
                          style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'Poppins-Light',
                            color: controller.selectedPriceIndex == 2
                                ? Colors.white
                                : AppColor.b,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Container(
                      height: 35,
                      width: 230,
                      child: OTPTextField(
                        //controller: otpController,
                        length: 6,
                        width: MediaQuery.of(context).size.width,
                        textFieldAlignment: MainAxisAlignment.spaceBetween,
                        fieldWidth: 34,
                        fieldStyle: FieldStyle.box,
                        outlineBorderRadius: 14,

                        otpFieldStyle: OtpFieldStyle(
                          borderColor:
                              Color(0xffb97f67), // Set the border color here
                          focusBorderColor: Color(
                              0xffb97f67), // Set the focused border color here
                          disabledBorderColor: Color(0xffb97f67),
                          //enabledBorderColor: Color(0xffb97f67),
                        ),

                        style: const TextStyle(fontSize: 16),

                        onChanged: (pin) {
                          print("Changed: " + pin);
                          controller.changeSelectedPriceIndex(2);
                          print(controller.selectedPriceIndex);
                          controller.AllOrPrice = int.tryParse(pin) ??
                              -1; //controller.AllOrPrice=pin;
                          controller.onInit();
                        },
                        onCompleted: (pin) {
                          controller.changeSelectedPriceIndex(2);
                          print("Completed: " + pin);
                          controller.AllOrPrice = int.tryParse(pin) ??
                              -1; //controller.AllOrPrice=pin;
                          controller.onInit();
                          //controller.goToNewPasswordScreen(pin);
                        },
                      ),
                    ),
                    SizedBox(
                      width: 3,
                    ),
                    Text(
                      "SYP".tr,
                      style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'Poppins-Light',
                          color: AppColor.a),
                    )
                  ],
                ),
              ),
            ),
          ),
          Divider(
            thickness: 7,
            color: Colors.grey[200],
          ),
          Expanded(
            child: GetBuilder<AddToSupplementControllerImpl>(
              //id: 'food',
              builder: (controller) {
                //if (controller.statusRequest == StatusRequest.loading) {
                //return Center(child: CircularProgressIndicator());
                //} else if (controller.statusRequest == StatusRequest.success) {
                return ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: controller.Food.length,
                  itemBuilder: (context, index) {
                    return _buildMenuItemCard(controller.Food[index], index);
                  },
                );
                //} else {
                //return Center(child: Image.asset('assets/image/nodata.jpg'));
                //}
              },
            ),
          ),
        ],
      ),
    ));
  }

  // Widget _buildMenuItemCard(FoDrAcByItemModel item, int index) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(horizontal: 8),
  //     child: Column(
  //       children: [
  //         Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Row(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Expanded(
  //                   flex: 3,
  //                   child: Column(
  //                     crossAxisAlignment: CrossAxisAlignment.start,
  //                     children: [
  //                       Text(
  //                         item.name ?? 'no name',
  //                         style: TextStyle(
  //                           fontFamily: 'OleoScript',
  //                           fontSize: 19.0,
  //                           color: AppColor.b,
  //                         ),
  //                       ),
  //                       const SizedBox(height: 4),
  //                       SingleChildScrollView(
  //                         scrollDirection: Axis.horizontal,
  //                         child: Row(
  //                           children: [
  //                             Text(
  //                               '📄 ${item.description}',
  //                               style: TextStyle(
  //                                 fontSize: 11.0,
  //                                 fontFamily: 'OleoScript',
  //                                 color: Color(0xffadadad),
  //                               ),
  //                             ),
  //                             const SizedBox(width: 6),
  //                           ],
  //                         ),
  //                       ),
  //                       const SizedBox(height: 6),
  //                       if (item.countryOfOrigin != null)
  //                         Text(
  //                           "🌏 ${"origin".tr}: ${item.countryOfOrigin}",
  //                           style: TextStyle(
  //                             fontSize: 11.0,
  //                             fontFamily: 'OleoScript',
  //                             color: Color(0xffadadad),
  //                           ),
  //                         ),
  //                       if (item.numOfItem != 0)
  //                         Text(
  //                           "${"Quantity : ".tr} ${item.numOfItem}",
  //                           style: TextStyle(
  //                             fontSize: 11.0,
  //                             fontFamily: 'OleoScript',
  //                             color: Color(0xffadadad),
  //                           ),
  //                         ),
  //                       SingleChildScrollView(
  //                         scrollDirection: Axis.horizontal,
  //                         child: Row(
  //                           //crossAxisAlignment: CrossAxisAlignment.center,
  //                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                           children: [
  //                             // Container(
  //                             //   height: 35,
  //                             //   width: 100,
  //                             //   child: ElevatedButton(
  //                             //     onPressed: () {
  //                             //       print(
  //                             //           'location_id ${controller.location_id}');
  //                             //       print('itemType ${controller.itemType}');
  //                             //       print(
  //                             //           'categoryId ${controller.categoryId}');
  //                             //       print('orderId ${controller.orderId}');
  //                             //       controller.addItemToSupp(
  //                             //           item.id!, item.quantity!);
  //                             //       // print('name ${controller.TitleOfTheCategoryPage}');
  //                             //       // print('itemid ${controller.categoryItemId}');
  //                             //       // print('quantity of ${item.name} is ${item.quantity}');
  //                             //       // print('type ${controller.TypeOfItem}');
  //                             //       // print('id ${item.id}');
  //                             //       // if(controller.TypeOfItem!='accessory')
  //                             //       // {controller.addItemToCart(item.id!, item.quantity!);}
  //                             //       // else
  //                             //       // {
  //                             //       //   controller.addItemToCartButAccessory(item.id!, item.quantity!);
  //                             //       // }
  //                             //     },
  //                             //     style: ElevatedButton.styleFrom(
  //                             //       primary: AppColor.b,
  //                             //       shape: RoundedRectangleBorder(
  //                             //         borderRadius: BorderRadius.circular(16),
  //                             //       ),
  //                             //     ),
  //                             //     child: Text(
  //                             //       '${"add".tr}  ${item.price! * item.quantity!} ${item.currency}',
  //                             //       style: TextStyle(
  //                             //         fontFamily: 'OleoScript',
  //                             //         fontSize: 8,
  //                             //         color: Colors.white,
  //                             //       ),
  //                             //     ),
  //                             //   ),
  //                             // ),

  //                             InkWell(
  //                               onTap: () {
  //                                 print(
  //                                     'location_id ${controller.location_id}');
  //                                 print('itemType ${controller.itemType}');
  //                                 print('categoryId ${controller.categoryId}');
  //                                 print('orderId ${controller.orderId}');
  //                                 controller.addItemToSupp(
  //                                     item.id!, item.quantity!);
  //                               },
  //                               child: Container(
  //                                 height: 24,
  //                                 width: 90,
  //                                 decoration: BoxDecoration(
  //                                   color: AppColor
  //                                       .b, // Same background color as the ElevatedButton
  //                                   borderRadius: BorderRadius.circular(16),
  //                                 ),
  //                                 child: Center(
  //                                   child: Text(
  //                                     '${"add".tr}  ${item.price! * item.quantity!} ${item.currency}',
  //                                     style: TextStyle(
  //                                       fontFamily: 'OleoScript',
  //                                       fontSize: 9,
  //                                       color: Colors.white,
  //                                     ),
  //                                   ),
  //                                 ),
  //                               ),
  //                             ),
  //                             SizedBox(
  //                               width: 15,
  //                             ),
  //                             Container(
  //                               padding:
  //                                   const EdgeInsets.symmetric(horizontal: 8),
  //                               decoration: BoxDecoration(
  //                                 borderRadius: BorderRadius.circular(6),
  //                               ),
  //                               child: Row(
  //                                 children: [
  //                                   GestureDetector(
  //                                     onTap: () {
  //                                       //
  //                                       Get.find<
  //                                               AddToSupplementControllerImpl>()
  //                                           .decrementQuantity(index);
  //                                     },
  //                                     child: Text(
  //                                       '-',
  //                                       style: TextStyle(
  //                                         fontSize: 20.0,
  //                                         fontWeight: FontWeight.bold,
  //                                         color: AppColor.b,
  //                                       ),
  //                                     ),
  //                                   ),
  //                                   const SizedBox(width: 10),

  //                                   SizedBox(
  //                                     width: 45, // Adjust width as needed

  //                                     child: TextFormField(
  //                                       textAlign: TextAlign.center,
  //                                       keyboardType: TextInputType.number,
  //                                       controller: TextEditingController(
  //                                           text: '${item.quantity}'),
  //                                       onChanged: (newValue) {
  //                                         int newQuantity =
  //                                             int.tryParse(newValue) ?? 1;
  //                                         Get.find<
  //                                                 AddToSupplementControllerImpl>()
  //                                             .updateQuantity(
  //                                                 index, newQuantity);
  //                                       },
  //                                       style: TextStyle(
  //                                         fontSize: 18.0,
  //                                         fontFamily: 'OleoScript',
  //                                       ),
  //                                       decoration: InputDecoration(
  //                                         contentPadding:
  //                                             EdgeInsets.symmetric(vertical: 1),
  //                                         border: OutlineInputBorder(
  //                                           borderSide:
  //                                               BorderSide(color: Colors.white),
  //                                           borderRadius:
  //                                               BorderRadius.circular(4),
  //                                         ),
  //                                         enabledBorder: OutlineInputBorder(
  //                                           borderSide:
  //                                               BorderSide(color: Colors.white),
  //                                           borderRadius:
  //                                               BorderRadius.circular(4),
  //                                         ),
  //                                         focusedBorder: OutlineInputBorder(
  //                                           borderSide:
  //                                               BorderSide(color: Colors.white),
  //                                           borderRadius:
  //                                               BorderRadius.circular(4),
  //                                         ),
  //                                         disabledBorder: OutlineInputBorder(
  //                                           borderSide:
  //                                               BorderSide(color: Colors.white),
  //                                           borderRadius:
  //                                               BorderRadius.circular(4),
  //                                         ),
  //                                       ),
  //                                     ),
  //                                   ),
  //                                   // Padding(
  //                                   //   padding: const EdgeInsets.only(top: 4),
  //                                   //   child: Text(
  //                                   //     '${item.quantity}',
  //                                   //     style: TextStyle(
  //                                   //       fontSize: 20.0,
  //                                   //       fontFamily: 'OleoScript',
  //                                   //     ),
  //                                   //   ),
  //                                   // ),
  //                                   const SizedBox(width: 10),
  //                                   GestureDetector(
  //                                     onTap: () {
  //                                       Get.find<
  //                                               AddToSupplementControllerImpl>()
  //                                           .incrementQuantity(index);
  //                                     },
  //                                     child: Text(
  //                                       '+',
  //                                       style: TextStyle(
  //                                         fontSize: 20.0,
  //                                         fontWeight: FontWeight.bold,
  //                                         color: AppColor.b,
  //                                       ),
  //                                     ),
  //                                   ),
  //                                 ],
  //                               ),
  //                             ),
  //                           ],
  //                         ),
  //                       ),
  //                     ],
  //                   ),
  //                 ),
  //                 Stack(
  //                   children: [
  //                     ClipRRect(
  //                       borderRadius: BorderRadius.circular(8),
  //                       child: Image.network(
  //                         item.picture!,
  //                         height: 115.0,
  //                         width: 150.0,
  //                         fit: BoxFit.cover,
  //                       ),
  //                     ),
  //                     Positioned(
  //                       left: 122,
  //                       top: 2,
  //                       child: CircleAvatar(
  //                         radius: 12,
  //                         backgroundColor: Colors.white,
  //                         child: IconButton(
  //                           onPressed: () {
  //                             // print(item.is_favorite);
  //                             if (item.is_favorite == false) {
  //                               controller.addItemToFav(item.id!);
  //                             } else {
  //                               controller.removeItemToFav(item.id!);
  //                             }
  //                           },
  //                           icon: item.is_favorite == false
  //                               ? Icon(
  //                                   Icons.favorite_outline,
  //                                   color: Colors.red,
  //                                   size: 16,
  //                                 )
  //                               : Icon(
  //                                   Icons.favorite,
  //                                   color: Colors.red,
  //                                   size: 16,
  //                                 ),
  //                           padding: EdgeInsets.zero,
  //                           alignment: Alignment.center,
  //                         ),
  //                       ),
  //                     ),
  //                   ],
  //                 ),
  //               ],
  //             ),
  //           ],
  //         ),
  //         Divider(
  //           thickness: 1,
  //           color: Colors.black38,
  //         ),
  //       ],
  //     ),
  //   );
  // }


  Widget _buildMenuItemCard(FoDrAcByItemModel item, int index) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8),
    child: Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                          fontSize: 19.0,
                          color: AppColor.b,
                        ),
                      ),
                      const SizedBox(height: 4),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            Text(
                              '📄 ${item.description}',
                              style: TextStyle(
                                fontSize: 11.0,
                                fontFamily: 'OleoScript',
                                color: Color(0xffadadad),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      if (item.countryOfOrigin != null)
                        Text(
                          "🌏 ${"origin".tr}: ${item.countryOfOrigin}",
                          style: TextStyle(
                            fontSize: 11.0,
                            fontFamily: 'OleoScript',
                            color: Color(0xffadadad),
                          ),
                        ),
                      if (item.numOfItem != 0)
                        Text(
                          "${"Quantity : ".tr} ${item.numOfItem}",
                          style: TextStyle(
                            fontSize: 11.0,
                            fontFamily: 'OleoScript',
                            color: Color(0xffadadad),
                          ),
                        ),
                        SizedBox(height: 10,),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () {
                                print('location_id ${controller.location_id}');
                                print('itemType ${controller.itemType}');
                                print('categoryId ${controller.categoryId}');
                                print('orderId ${controller.orderId}');
                                controller.addItemToSupp(item.id!, item.quantity!);
                              },
                              child: Container(
                                height: 24,
                                width: 90,
                                decoration: BoxDecoration(
                                  color: AppColor.b,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Center(
                                  child: Text(
                                    '${"add".tr}  ${item.price! * item.quantity!} ${item.currency}',
                                    style: TextStyle(
                                      fontFamily: 'OleoScript',
                                      fontSize: 9,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 15,
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      Get.find<AddToSupplementControllerImpl>()
                                          .decrementQuantity(index);
                                    },
                                    child: Text(
                                      '-',
                                      style: TextStyle(
                                        fontSize: 20.0,
                                        fontWeight: FontWeight.bold,
                                        color: AppColor.b,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  SizedBox(
                                    width: 45,
                                    child: TextFormField(
                                      textAlign: TextAlign.center,
                                      keyboardType: TextInputType.number,
                                      controller: TextEditingController(
                                          text: '${item.quantity}'),
                                      onChanged: (newValue) {
                                        int newQuantity =
                                            int.tryParse(newValue) ?? 1;
                                        Get.find<AddToSupplementControllerImpl>()
                                            .updateQuantity(index, newQuantity);
                                      },
                                      style: TextStyle(
                                        fontSize: 18.0,
                                        fontFamily: 'OleoScript',
                                      ),
                                      decoration: InputDecoration(
                                        contentPadding:
                                            EdgeInsets.symmetric(vertical: 1),
                                        border: OutlineInputBorder(
                                          borderSide: BorderSide(color: Colors.white),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(color: Colors.white),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(color: Colors.white),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        disabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(color: Colors.white),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  GestureDetector(
                                    onTap: () {
                                      Get.find<AddToSupplementControllerImpl>()
                                          .incrementQuantity(index);
                                    },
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
                        width: 150.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      left: 122,
                      top: 2,
                      child: CircleAvatar(
                        radius: 12,
                        backgroundColor: Colors.white,
                        child: IconButton(
                          onPressed: () {
                            if (item.is_favorite == false) {
                              controller.addItemToFav(item.id!);
                            } else {
                              controller.removeItemToFav(item.id!);
                            }
                          },
                          icon: item.is_favorite == false
                              ? Icon(
                                  Icons.favorite_outline,
                                  color: Colors.red,
                                  size: 16,
                                )
                              : Icon(
                                  Icons.favorite,
                                  color: Colors.red,
                                  size: 16,
                                ),
                          padding: EdgeInsets.zero,
                          alignment: Alignment.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        Container(
          child: Divider(
            thickness: 1,
            color: Color(0xffadadad),
          ),
        ),
      ],
    ),
  );
}

}
