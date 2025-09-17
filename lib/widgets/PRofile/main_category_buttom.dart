// ignore_for_file: prefer_const_constructors

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/PROFILECONTROLLER/Profile_Controller.dart';
import 'package:event_management/widgets/PRofile/profile_category.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainProfileButtenCategories extends StatelessWidget {
  const MainProfileButtenCategories({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileControllerImp>(
      builder: (controller) => Container(
        height: 120,
        color: AppColor.white,
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 10,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child:  Text(
                  "Profile Categories".tr,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                      color: AppColor.profileText,fontFamily: "OleoScript"),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ...List.generate(
                      ProfileCategoriesList.length,
                      (index) => GestureDetector(
                        onTap: () {
                          // Navigate to the respective page
                          controller.onChange(index);
                          controller.pageController.animateToPage(
                            index,
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: AnimatedContainer(
                          margin: const EdgeInsets.symmetric(horizontal: 5),
                          duration: const Duration(milliseconds: 600),
                          width: 83,
                          height: 35,
                          decoration: BoxDecoration(
                            color: ProfileCategoriesList[index].color,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: controller.currentPage == index
                                  ? AppColor.chosenText
                                  : AppColor.white,
                              width: 1,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                
                                children: [
                                  SizedBox(
                                    height: 16,
                                    width: 16,
                                    child: Image.asset(
                                        ProfileCategoriesList[index].image!),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    "${ProfileCategoriesList[index].categories}",
                                    style: const TextStyle(
                                        fontSize: 13, color: AppColor.white),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 10,)
            ],
          ),
        ),
      ),
    );
  }
}
