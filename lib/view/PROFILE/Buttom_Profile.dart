
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/constatn/app_images.dart';
import 'package:event_management/controller/PROFILECONTROLLER/Buttom_Profile_Controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomProfile extends StatelessWidget {
  const BottomProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    BottomProfileControllerImp controller =
        Get.put(BottomProfileControllerImp());
    return Column(
      children: [
        const SizedBox(
          height:20,
        ),
        InkWell(
          onTap: () {
            controller.deletAcount();
          },
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: SizedBox(
                  width: 30,
                  height: 30,
                  child: Image.asset(AppImage.trash,height: 40,),
                ),
              ),
               Text(
                "Delete Account".tr,
                style:
                    TextStyle(fontSize: 22, color: AppColor.insideTextFile,fontFamily: 'OleoScript'),
              )
            ],
          ),
        ),
        Row(
          children: [
            const SizedBox(
              width: 5,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 6),
              child: SizedBox(
                width: 25,
                height: 25,
                child: Image.asset(AppImage.leave),
              ),
            ),
            const SizedBox(width: 5),
            InkWell(
              onTap: () {
                controller.logout();
              },
              child:  Text(
                "Log Out".tr,
                style: TextStyle(fontSize: 22, color: Colors.red,fontFamily: 'OleoScript'),
              ),
            )
          ],
        ),
        //SizedBox(height: 100,)
      ],
    );
  }
}
