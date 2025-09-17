// import 'package:ecommerce_manegmeant_system/controller/onboardingcontroller.dart';
// import 'package:ecommerce_manegmeant_system/core/constatn/app_color.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/view/onbarding/onboardingList.dart';
import 'package:event_management/view/onbarding/onboardingcontroller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

//import '../../../data/data_source/static/onboarding.dart';

class CustomDoteOnboarding extends StatelessWidget {
  const CustomDoteOnboarding({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardingControllerImp>(
      builder: (controller) => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ...List.generate(
            onBoardingList.length,
            (index) => AnimatedContainer(
              margin: EdgeInsets.only(right: 10),
              duration: const Duration(milliseconds: 600),
              width: controller.currentpage == index ? 12 : 5,
              height: controller.currentpage == index ? 12 : 5,
              decoration: BoxDecoration(
                color: AppColor.chosenText,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          )
        ],
      ),
    );
  }
}
