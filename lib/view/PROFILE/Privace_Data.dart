// ignore_for_file: prefer_const_constructors

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/PROFILECONTROLLER/Privacy_data_Controller.dart';
import 'package:event_management/view/PROFILE/Buttom_Profile.dart';
import 'package:event_management/widgets/PRofile/profile_textform.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PrivacyData extends GetView<PrivacyDataControllerImp> {
  const PrivacyData({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(PrivacyDataControllerImp());
    return SingleChildScrollView(
      child: Column(
        children: [
          SingleChildScrollView(
            child: Container(
              //height: 700,
              width: double.infinity,
              color: AppColor.white,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: GetBuilder<PrivacyDataControllerImp>(
                  builder: (controller) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child:  Text(
                          "Privacy Data".tr,
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                              fontFamily: "OleoScript",
                              color: AppColor.profileText),
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: ProfileTextFormFile(
                          label: 'Name'.tr,
                          hintText: "${controller.getPrivacy['name']}",
                          width: 310,
                          myController: controller.userName,
                          textTyp: TextInputType.name,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: ProfileTextFormFile(
                          label: 'email'.tr,
                          hintText: "${controller.getPrivacy['email']}",
                          width: 310,
                          myController: controller.email,
                          textTyp: TextInputType.emailAddress,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: ProfileTextFormFile(
                          label: 'phone Number'.tr,
                          hintText: "${controller.getPrivacy['phone_number']}",
                          width: 310,
                          myController: controller.phoneNumber,
                          textTyp: TextInputType.phone,
                        ),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ProfileTextFormFile(
                              label: 'Password'.tr,
                              hintText: "*********",
                              width: 180,
                              myController: controller.password,
                              textTyp: TextInputType.name,
                            ),
                            InkWell(
                              onTap: () {
                                controller.savePrivacyData();
                              },
                              child: Container(
                                width: 100,
                                height: 35,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: AppColor.chosenText),
                                child:  Center(
                                  child: Text(
                                    "SAVE".tr,
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: AppColor.white),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 29,
                      ),
                      Container(
                        color:Colors.grey[200],
                        width: double.infinity,
                        height: 5,
                      ),
      
      
                      const BottomProfile(),
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}