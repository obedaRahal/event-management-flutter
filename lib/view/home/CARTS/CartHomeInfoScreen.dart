// ignore_for_file: prefer_const_constructors, must_be_immutable, prefer_interpolation_to_compose_strings, avoid_print, sized_box_for_whitespace, deprecated_member_use

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/homeControllers/CARTHOME/CartHomeInfoController.dart';
import 'package:event_management/model/RESERVATION/FoDrAcByItemModel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';

class CartHomeInfoScreen extends StatelessWidget {
  CartHomeInfoScreen({super.key});
  CartHomeInfoControllerImpl controller = Get.put(CartHomeInfoControllerImpl());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
            child: GetBuilder<CartHomeInfoControllerImpl>(
          builder: (controller) => Text(
            "${controller.cartType.tr}         ",
            style: TextStyle(
              color: AppColor.title,
              fontSize: 24,
              fontFamily: 'Poppins-SemiBold',
            ),
          ),
        )),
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
              child: GetBuilder<CartHomeInfoControllerImpl>(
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
                        style: const TextStyle(fontSize: 20),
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
            child: GetBuilder<CartHomeInfoControllerImpl>(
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
          // Expanded(
          //   child: GetBuilder<listFooDrAccControllerImpl>(
          //     id: 'items',
          //     builder: (controller) => ListView.builder(
          //       padding: const EdgeInsets.all(8),
          //       itemCount: controller.items.length,
          //       itemBuilder: (context, index) {
          //         return _buildMenuItemCard(controller.items[index], index);
          //       },
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }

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
                        if (controller.notAccessory)
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              //crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Container(
                                //   height: 23,
                                //   child: ElevatedButton(
                                //     onPressed: () {
                                //       print('notAccessory ${controller.notAccessory}');
                                //       // print('itemType ${controller.itemType}');
                                //       // print('categoryId ${controller.categoryId}');
                                //       // print('name ${controller.TitleOfTheCategoryPage}');
                                //       // print('itemid ${controller.categoryItemId}');
                                //       // print('quantity of ${item.name} is ${item.quantity}');
                                //       // print('type ${controller.TypeOfItem}');
                                //       // print('id ${item.id}');
                                //       // if(controller.TypeOfItem!='accessory')
                                //       // {controller.addItemToCart(item.id!, item.quantity!);}
                                //       // else
                                //       // {
                                //          controller.addItemToCart(item.id!, item.quantity!);
                                //       // }
                                //     },
                                //     style: ElevatedButton.styleFrom(
                                //       primary: AppColor.b,
                                //       shape: RoundedRectangleBorder(
                                //         borderRadius: BorderRadius.circular(16),
                                //       ),
                                //     ),
                                //     child: Text(
                                //       '${"add".tr}            ${item.price! * item.quantity!} ${item.currency}',
                                //       style: TextStyle(
                                //         fontFamily: 'OleoScript',
                                //         fontSize: 11,
                                //         color: Colors.white,
                                //       ),
                                //     ),
                                //   ),
                                // ),

                                InkWell(
                                  onTap: () {
                                    print(
                                        'notAccessory ${controller.notAccessory}');
                                    // print('itemType ${controller.itemType}');
                                    // print('categoryId ${controller.categoryId}');
                                    // print('name ${controller.TitleOfTheCategoryPage}');
                                    // print('itemid ${controller.categoryItemId}');
                                    // print('quantity of ${item.name} is ${item.quantity}');
                                    // print('type ${controller.TypeOfItem}');
                                    // print('id ${item.id}');
                                    // if(controller.TypeOfItem!='accessory')
                                    // {controller.addItemToCart(item.id!, item.quantity!);}
                                    // else
                                    // {
                                    controller.addItemToCart(
                                        item.id!, item.quantity!);
                                    // }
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
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 8),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () {
                                          //
                                          Get.find<CartHomeInfoControllerImpl>()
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
                                        width: 45, // Adjust width as needed

                                        child: TextFormField(
                                          textAlign: TextAlign.center,
                                          keyboardType: TextInputType.number,
                                          controller: TextEditingController(
                                              text: '${item.quantity}'),
                                          onChanged: (newValue) {
                                            int newQuantity =
                                                int.tryParse(newValue) ?? 1;
                                            Get.find<
                                                    CartHomeInfoControllerImpl>()
                                                .updateQuantity(
                                                    index, newQuantity);
                                          },
                                          style: TextStyle(
                                            fontSize: 18.0,
                                            fontFamily: 'OleoScript',
                                          ),
                                          decoration: InputDecoration(
                                            contentPadding:
                                                EdgeInsets.symmetric(
                                                    vertical: 1),
                                            border: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Colors.white),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Colors.white),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Colors.white),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            disabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Colors.white),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                          ),
                                        ),
                                      ),
                                      // Padding(
                                      //   padding: const EdgeInsets.only(top: 4),
                                      //   child: Text(
                                      //     '${item.quantity}',
                                      //     style: TextStyle(
                                      //       fontSize: 20.0,
                                      //       fontFamily: 'OleoScript',
                                      //     ),
                                      //   ),
                                      // ),
                                      const SizedBox(width: 10),
                                      GestureDetector(
                                        onTap: () {
                                          Get.find<CartHomeInfoControllerImpl>()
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
                              // print(item.is_favorite);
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
          Divider(
            thickness: 1,
            color: Colors.black38,
          ),
        ],
      ),
    );
  }
}
