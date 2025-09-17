//import 'package:ecommerce_manegmeant_system/controller/onboardingcontroller.dart';
//import 'package:ecommerce_manegmeant_system/core/constatn/app_color.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/view/onbarding/custembutten.dart';
import 'package:event_management/view/onbarding/onboardingList.dart';
import 'package:event_management/view/onbarding/onboardingcontroller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

//import '../../../data/data_source/static/onboarding.dart';

class CustomSliderOnboarding extends GetView<OnboardingControllerImp> {
  const CustomSliderOnboarding({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height :723,
      child: 
      PageView.builder(
        controller: controller.pagecontroller,
        onPageChanged: (value) {
          controller.onchanged(value);
        },
        itemCount: onBoardingList.length,
        itemBuilder: (context, i) => SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 25),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  onBoardingList[i].title!,
                  style: const TextStyle(
                      fontSize: 36,
                      //fontWeight: FontWeight.bold,
                      fontFamily: 'RobotoCondensed',
                      color: AppColor.black),
                ),
                
              ),
              SizedBox(height: 10,),
              Padding(
                padding: const EdgeInsets.only(right: 45),
                child: Text(
                  onBoardingList[i].body!,
                  style: const TextStyle(fontSize: 18, color: Color.fromARGB(255, 201, 201, 201) ,fontFamily: "coolvetica"),
                ),
              ),
                          SizedBox(height: 20,),
              
              Padding(
                padding: const EdgeInsets.only(left: 8 ,right: 280 ,bottom: 8,top: 6),
                child: CustomButten(),
              ),
              Image.asset(onBoardingList[i].image! ),
              //const SizedBox(height: 4),
              
              
            ],
          ),
        ),
      ),
    );
  }
}
