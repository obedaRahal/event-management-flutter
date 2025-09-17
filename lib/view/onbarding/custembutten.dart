import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/view/onbarding/onboardingcontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

//import '../../../controller/onboardingcontroller.dart';
//import '../../../core/constatn/app_color.dart';

class CustomButten extends GetView<OnboardingControllerImp> {
  const CustomButten({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      //margin: const EdgeInsets.only(bottom: 30),
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20), color: AppColor.chosenText),
      child: MaterialButton(
        onPressed: () {
          controller.next();
        },
        child: const Text(
          ">>>",
          style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: AppColor.white),
        ),
      ),
    );
  }
}
