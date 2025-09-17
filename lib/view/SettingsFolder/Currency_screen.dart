
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/SETTINGS/CurrencyController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CurrencyScreen extends StatelessWidget {
  const CurrencyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String currType = 'USD';
    CurrencyControllerImp controller = Get.put(CurrencyControllerImp());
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
                "${"Currency".tr}  ",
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
              height: 350,
              width: 390,
              color: AppColor.white,
              child: GetBuilder<CurrencyControllerImp>(
                builder: (controller) => ListView.builder(
                  itemCount: controller.currencyData.length,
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
                                  '${controller.currencyData[index]['currency']}',
                                  style: TextStyle(
                                      color: controller.currencyData[index]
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
                          InkWell(
                            onTap: () {
                              if (controller.currencyData[index]['index'] ==
                                  0) {
                                currType = 'USD';
                              }
                              if (controller.currencyData[index]['index'] ==
                                  1) {
                                currType = 'EUR';
                              }
                              if (controller.currencyData[index]['index'] ==
                                  2) {
                                currType = 'SYP';
                              }
                              if (controller.currencyData[index]['index'] ==
                                  3) {
                                currType = 'AED';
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
                                        color: controller.currencyData[index]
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
                                        border:
                                            Border.all(color: AppColor.black),
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        color: controller.currencyData[index]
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
              )),
          SizedBox(
            height: 5,
          ),
          InkWell(
            onTap: () {
              String newCurrencyType = currType;
              controller.updateCurrency(newCurrencyType);
            },
            child: Container(
              width: 360,
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: AppColor.settingsTitel,
              ),
              child: Center(
                child: Text(
                  'Submit'.tr,
                  style: TextStyle(
                      //fontWeight: FontWeight.bold,
                      fontSize: 25,
                      fontFamily: 'OleoScript',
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
