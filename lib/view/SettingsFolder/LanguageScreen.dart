import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/SETTINGS/LanguageController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String langType = 'en';
    LanguageControllerImp controller = Get.put(LanguageControllerImp());
    return Container(
      decoration: const BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(20), topLeft: Radius.circular(20))),
      height: double.infinity,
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
              const SizedBox(width: 100),
              Text(
                "${"Language".tr}    ".tr,
                style: TextStyle(
                    color: AppColor.mainTextProfile,
                    fontSize: 26,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Container(
            height: 1,
            color: Colors.grey[200],
          ),
          const SizedBox(
            height: 5,
          ),
          Container(
            height: 340,
            width: 390,
            color: AppColor.white,
            child: GetBuilder<LanguageControllerImp>(
              builder: (controller) => ListView.builder(
                itemCount: controller.languageData.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: const EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: AppColor.settingsContainer),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          margin: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              const SizedBox(
                                width: 18,
                              ),
                              Text(
                                '${controller.languageData[index]['language']}',
                                style: TextStyle(
                                    color: controller.languageData[index]
                                                ['index'] ==
                                            controller.newIndex
                                        ? AppColor.settingsTitel
                                        : AppColor.grey,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ),
                        //-----------------------language---------------------
                        InkWell(
                          onTap: () {
                            if (controller.languageData[index]['index'] == 0) {
                              langType = 'en';
                            }
                            if (controller.languageData[index]['index'] == 1) {
                              langType = 'ar';
                            }
                            if (controller.languageData[index]['index'] == 2) {
                              langType = 'zh';
                            }
                            if (controller.languageData[index]['index'] == 3) {
                              langType = 'fr';
                            }
                            if (controller.languageData[index]['index'] == 4) {
                              langType = 'de';
                            }
                            if (controller.languageData[index]['index'] == 5) {
                              langType = 'hi';
                            }
                            if (controller.languageData[index]['index'] == 6) {
                              langType = 'ru';
                            }
                            if (controller.languageData[index]['index'] == 7) {
                              langType = 'es';
                            }
                            controller.newIndexColor(index);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: controller.languageData[index]
                                                  ['index'] ==
                                              controller.newIndex
                                          ? AppColor.settingsTitel
                                          : AppColor.black),
                                  borderRadius: BorderRadius.circular(100)),
                              child: Center(
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                      border: Border.all(color: AppColor.black),
                                      borderRadius: BorderRadius.circular(100),
                                      color: controller.languageData[index]
                                                  ['index'] ==
                                              controller.newIndex
                                          ? AppColor.settingsTitel
                                          : AppColor.white),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          InkWell(
            onTap: () {
              String newLangType = langType;
              controller.updateLanguage(newLangType);
            },
            child: Container(
              width: 360,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColor.settingsTitel,
              ),
              child:  Center(
                child: Text(
                  'submit'.tr,
                  style: TextStyle(
                      //  fontWeight: FontWeight.bold,
                      fontFamily: 'OleoScript',
                      fontSize: 25,
                      color: AppColor.white),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
