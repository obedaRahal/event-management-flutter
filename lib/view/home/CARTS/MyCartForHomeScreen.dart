// ignore_for_file: prefer_const_constructors, file_names, unused_element, sized_box_for_whitespace, deprecated_member_use, prefer_const_literals_to_create_immutables, avoid_print

import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/ReservationCONTR/CartController.dart';
import 'package:event_management/controller/homeControllers/CARTHOME/MyCartForHomeController.dart';
import 'package:event_management/model/RESERVATION/CartModel.dart';
import 'package:event_management/widgets/ForCart/CustomGesturForCart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyCartForHomeScreen extends StatelessWidget {
  MyCartForHomeScreen({super.key});
  final MyCartForHomeControllerImpl controller = Get.put(MyCartForHomeControllerImpl());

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
          child: Text(
            "My Cart".tr,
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
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Text(
              "Sort By Elements...".tr,
              style: TextStyle(fontSize: 20, color: AppColor.a),
            ),
          ),
          GetBuilder<MyCartForHomeControllerImpl>(
            id: 'elementIndex',
            builder: (controller) => Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CustomGesturForCart(
                    text: "all".tr,
                    isSelected: controller.selectedElementIndex == 1,
                    onTap: () {
                      controller.changeSelectedElementIndex(1, 'all');
                    },
                    paddingHorizonal: 30,
                  ),
                  CustomGesturForCart(
                    text: "Food".tr,
                    isSelected: controller.selectedElementIndex == 2,
                    onTap: () {
                      controller.changeSelectedElementIndex(2, 'food');
                    },
                    paddingHorizonal: 30,
                  ),
                  CustomGesturForCart(
                    text: "Drink".tr,
                    isSelected: controller.selectedElementIndex == 3,
                    onTap: () {
                      controller.changeSelectedElementIndex(3, 'drink');
                    },
                    paddingHorizonal: 30,
                  ),
                  // CustomGesturForCart(
                  //   text: "Accessory".tr,
                  //   isSelected: controller.selectedElementIndex == 4,
                  //   onTap: () {
                  //     controller.changeSelectedElementIndex(4, 'accessory');
                  //   },
                  // ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Divider(
              thickness: 7,
              color: Colors.grey[200],
            ),
          ),
          Expanded(
            child: GetBuilder<MyCartForHomeControllerImpl>(
              id: 'CartList',
              builder: (controller) {
                if (controller.statusRequest == StatusRequest.loading) {
                  return Center(child: CircularProgressIndicator());
                } else if (controller.statusRequest == StatusRequest.success) {
                  return ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: controller.CartList.length,
                    itemBuilder: (context, index) {
                      return _buildItemForCart(
                          controller.CartList[index], index);
                    },
                  );
                } else {
                  return Center(child: Image.asset('assets/image/nodata.jpg'));
                }
              },
            ),
          ),
          Divider(
            thickness: 7,
            color: Colors.grey[200],
          ),
          GetBuilder<MyCartForHomeControllerImpl>(
              id: 'CartList',
              builder: (controller) => Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Total Price'.tr,
                              style: TextStyle(
                                  fontSize: 18,
                                  color: AppColor.b,
                                  fontFamily: 'Poppins-Light'),
                            ),
                            GetBuilder<MyCartForHomeControllerImpl>(
                                builder: (controller) => Text(
                                      controller.TotalPrice,
                                      //'98 000 000 sp',
                                      style: TextStyle(
                                          fontSize: 18,
                                          color: AppColor.b,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Poppins-Light'),
                                    ))
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Divider(
                          color: Color(0xffadadad),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        child: GestureDetector(
                          onTap: () {
                            print(controller.TotalItems);
                            print(controller.TotalPrice);
                            controller.deleteAllItems();
                          },
                          child: Container(
                            width: double.infinity,
                            padding: EdgeInsets.symmetric(
                              vertical: 7,
                              horizontal: 15,
                            ),
                            decoration: BoxDecoration(
                              color: AppColor.b,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: AppColor.b,
                              ),
                            ),
                            child: Text(
                              '${controller.TotalItems} ${'Items'.tr}                 ${'Delete All'.tr}',
                              style: TextStyle(
                                  fontSize: 17,
                                  fontFamily: 'OleoScript',
                                  color: Colors.white),
                            ),
                          ),
                        ),
                      )
                    ],
                  ))
        ],
      ),
    );
  }

  Widget _buildItemForCart(CartModel item, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 0.5),
          color: Color(0xffefefef),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name ?? 'no name',
                      style: TextStyle(
                        fontFamily: 'OleoScript',
                        fontSize: 18.0,
                        color: AppColor.b,
                      ),
                    ),
                    //SizedBox(height: 4),
                    Text(
                      "${'Price : '.tr}${item.price}".tr,
                      style: TextStyle(
                        fontSize: 14.0,
                        fontFamily: 'OleoScript',
                        color: Color(0xffadadad),
                      ),
                    ),
                    SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Stack(
                          children: [
                            Container(
                              height: 20,
                              width: 130,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(60),
                                color: AppColor.b,
                              ),
                              child: Center(
                                child: GetBuilder<MyCartForHomeControllerImpl>(
                                  id: 'CartList', // This ensures only the CartList part is updated
                                  builder: (controller) {
                                   // var item = controller.CartList[index];
                                    return Text(
                                      '${item.numOfItem}',
                                      style: TextStyle(
                                        fontSize: 17.0,
                                        fontFamily: 'OleoScript',
                                        color: AppColor.white,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            Positioned(
                              top: -9,
                              left: 10,
                              child: GestureDetector(
                                onTap: () {
                                  Get.find<MyCartForHomeControllerImpl>()
                                      .decrementQuantity(index,item.type??'');
                                      print('numofitem is ${item.numOfItem}');
                                      print('quantity is ${item.quantity}');
                                },
                                child: Text(
                                  '-',
                                  style: TextStyle(
                                    fontSize: 23.0,
                                    fontWeight: FontWeight.bold,
                                    color: AppColor.white,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              top: -9,
                              left: 105,
                              child: GestureDetector(
                                onTap: () {
                                  Get.find<MyCartForHomeControllerImpl>()
                                      .incrementQuantity(index,item.type??'');
                                },
                                child: Text(
                                  '+',
                                  style: TextStyle(
                                    fontSize: 23.0,
                                    fontWeight: FontWeight.bold,
                                    color: AppColor.white,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    //if (controller.ElementType != 'all')
                      Container(
                        height: 22,
                        //width: 1000,
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.red,
                            ),
                            borderRadius: BorderRadius.circular(60)),
                        child: ElevatedButton.icon(
                          onPressed: () {
                            print(item.id);
                            if(item.type!='accessory')
                            {
                              controller.removeItem(item.id ?? 0 ,item.type??'');
                            }
                            //else {
                              //controller.removeItemButAccessory(item.id ?? 0 ,item.type??'');
                            //}
                          },
                          style: ElevatedButton.styleFrom(
                            // primary: AppColor.white,
                            // onPrimary: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(60),
                            ),
                          ),
                          icon: Icon(
                            Icons.delete,
                            size: 20,
                            color: Colors.red,
                          ),
                          label: Text(
                            'Delete Item'.tr,
                            style: TextStyle(
                                fontFamily: 'OleoScript',
                                fontSize: 14.0,
                                color: Colors.red),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                item.picture!,
                height: 130.0,
                width: 160.0,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
