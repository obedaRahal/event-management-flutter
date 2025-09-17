//import 'package:ecommerce_manegmeant_system/controller/onboardingcontroller.dart';
// ignore_for_file: unused_import, unnecessary_import, unnecessary_const

import 'package:event_management/view/onbarding/custembutten.dart';
import 'package:event_management/view/onbarding/custemdote.dart';
import 'package:event_management/view/onbarding/onboardingcontroller.dart';
import 'package:event_management/view/onbarding/slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
// import '../widget/onboarding/custembutten.dart';
// import '../widget/onboarding/custemdote.dart';
// import '../widget/onboarding/slider.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(OnboardingControllerImp());
    return const SafeArea(
      child: const Scaffold(
        //backgroundColor: Colors.grey,
        body: SingleChildScrollView(
          child: Column(
            
          
            children: [
              SizedBox(height: 30,),
              CustomDoteOnboarding(),
              CustomSliderOnboarding(),
          
              // Expanded(
              //   flex: 1,
              //   child: Column(
              //     children: const [
              //       //CustomDoteOnboarding(),
              //       Spacer(
              //         flex: 2,
              //       ),
              //       CustomButten(),
              //     ],
              //   ),
              // )
            ],
          ),
        ),
      ),
    );
  }
}
