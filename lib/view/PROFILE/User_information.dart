// ignore_for_file: prefer_const_constructors

import 'dart:io';

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/constatn/app_images.dart';
import 'package:event_management/controller/PROFILECONTROLLER/General_Data_Controller.dart';
import 'package:event_management/controller/PROFILECONTROLLER/Privacy_data_Controller.dart';
import 'package:event_management/view/PROFILE/buttomSheetFunction.dart';
import 'package:event_management/view/PROFILE/imagePiker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class UserInformationProfile extends GetView<GeneralDataControllerImp> {
  const UserInformationProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(GeneralDataControllerImp());
    ImagePickersImp controllerIm = Get.put(ImagePickersImp());
    return Container(
      height: 200,
      color: AppColor.white,
      child: Center(
        child: Column(
          children: [
            const SizedBox(
              height: 20,
            ),
            Row(
              children: [
                const SizedBox(width: 20),
                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    color: AppColor.mainTextProfile,
                  ),
                ),
                //const SizedBox(width: 120),
                Center(
                  child: Text(
                    "               ${"My Profile".tr}  ".tr,
                    style: TextStyle(
                        color: AppColor.mainTextProfile,
                        fontSize: 25,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const SizedBox(width: 30),
                Stack(
                  children: [
                    // GetBuilder<GeneralDataControllerImp>(
                    //   builder: (controller) => CircleAvatar(
                    //     backgroundColor: AppColor.profileText,
                    //     radius: 50,
                    //     child: Obx(
                    //         () => controllerIm.selectedImagePath.value != ''
                    //             ? Image.file(
                    //                 File(controllerIm.selectedImagePath.value),
                    //                 fit: BoxFit.fill,
                    //               )
                    //            // : Image.asset(AppImage.maskUser)
                    //         : Image.network(
                    //             '${controller.getGeneral['profile_picture']}',
                    //             fit: BoxFit.cover,
                    //           ),

                    //         ),
                    //   ),
                    // ),
                    GetBuilder<GeneralDataControllerImp>(
                      builder: (controller) => CircleAvatar(
                        backgroundColor: AppColor.profileText,
                        radius: 50,
                        child: Obx(
                          () => controllerIm.selectedImagePath.value != ''
                              ? Image.file(
                                  File(controllerIm.selectedImagePath.value),
                                  fit: BoxFit.fill,
                                )
                              : Image.network(
                                  '${controller.getGeneral['profile_picture']}',
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Image.asset(AppImage.maskUser);
                                  },
                                ),
                        ),
                      ),
                    ),
                    // Positioned(
                    //   right: 7,
                    //   bottom: 7,
                    //   child: InkWell(
                    //     onTap: () => bottomSheetFunction(controllerIm),
                    //     child: CircleAvatar(
                    //       backgroundColor: AppColor.profileText,
                    //       radius: 10,
                    //       child: Image.asset(
                    //         AppImage.camera,
                    //         fit: BoxFit.fill,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
                const SizedBox(
                  width: 15,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "welcome back !".tr,
                      style: TextStyle(
                          color: AppColor.bluegrey,
                          fontSize: 20,
                          fontFamily: "OleoScript"),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    GetBuilder<PrivacyDataControllerImp>(
                      builder: (controller) => Text(
                        // 'jamil',
                        " ${controller.getPrivacy['name']}",
                        style: const TextStyle(
                            color: AppColor.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Icon(Icons.verified_user_rounded,
                            color: AppColor.verified),
                        SizedBox(
                          width: 4,
                        ),
                        Text(
                          "Verified".tr,
                          style: TextStyle(
                              color: AppColor.verified,
                              fontWeight: FontWeight.bold,
                              fontFamily: "OleoScript"),
                        ),
                      ],
                    )
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
