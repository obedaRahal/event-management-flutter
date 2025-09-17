// ignore_for_file: prefer_const_constructors

import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/constatn/app_images.dart';
import 'package:event_management/controller/PROFILECONTROLLER/General_Data_Controller.dart';
import 'package:event_management/view/PROFILE/Buttom_Profile.dart';
import 'package:event_management/widgets/PRofile/profile_textform.dart';
import 'package:event_management/widgets/dialogWarning.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GeneralData extends GetView<GeneralDataControllerImp> {
  const GeneralData({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.put(GeneralDataControllerImp());
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            color: AppColor.white,
            //height: 540,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: GetBuilder<GeneralDataControllerImp>(
                  builder: (controller) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 18),
                            child: Text(
                              "General Data".tr,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 22,
                                  color: AppColor.profileText,
                                  fontFamily: "OleoScript"),
                            ),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Container(
                              child: ProfileTextFormFile(
                                label: 'About me'.tr,
                                hintText:
                                    "${controller.getGeneral['about_me']}",
                                width: 310,
                                myController: controller.aboutMe,
                                textTyp: TextInputType.text,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 5,
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20),
                                  child: Text(
                                    'Birth-date'.tr,
                                    style: TextStyle(
                                        color: AppColor.mainTextProfile,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12),
                                  ),
                                ),
                                //const SizedBox(height: 5),
                                if (controller.getGeneral.isNotEmpty)
                                  Container(
                                    height: 40,
                                    child: InkWell(
                                      onTap: () async {
                                        DateTime? pickedDate =
                                            await showDatePicker(
                                          context: context,
                                          initialDate: DateTime
                                              .now(), // Default today's date
                                          firstDate: DateTime(
                                              1900), // Start from the year 1900
                                          lastDate: DateTime
                                              .now(), // End with the current date
                                        );

                                        if (pickedDate != null) {
                                          // Format the date as needed
                                          String formattedDate =
                                              "${pickedDate.toLocal()}"
                                                  .split(' ')[0];

                                          // Update the controller
                                          controller.birthDate.text =
                                              formattedDate;

                                          // Call update to refresh the UI
                                          controller.update();
                                        }
                                      },
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8),
                                            child: Container(
                                              width: 310,
                                              height: 40,
                                              decoration: BoxDecoration(
                                                //color: AppColor.genera,
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                border: Border.all(
                                                    color: Color(0xffd2d4d8),
                                                    width: 2),
                                              ),
                                              alignment: Alignment.centerLeft,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10),
                                              child: Text(
                                                controller.getGeneral.isNotEmpty
                                                    ? (controller.getGeneral[
                                                            'birth_date'] ??
                                                        'Default Value')
                                                    : (controller.birthDate.text
                                                            .isEmpty
                                                        ? 'Select Date'
                                                        : controller.birthDate
                                                            .text), // Placeholder text if no date selected
                                                style: TextStyle(
                                                  color: controller.birthDate
                                                          .text.isEmpty
                                                      ? Colors.grey
                                                      : AppColor.profileText,
                                                  fontSize: 16,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(left: 18),
                                            child: SizedBox(
                                              width: 20,
                                              height: 30,
                                              child: Image.asset(AppImage.pen),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                              ],
                            ),
                          ),

                          // Padding(
                          //   padding: const EdgeInsets.symmetric(horizontal: 10),
                          //   child: ProfileTextFormFile(
                          //     label: 'Birth-date'.tr,
                          //     hintText:
                          //         "${controller.getGeneral['birth_date']}",
                          //     width: 310,
                          //     myController: controller.birthDate,
                          //     textTyp: TextInputType.datetime,
                          //   ),
                          // ),
                          const SizedBox(
                            height: 15,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: ProfileTextFormFile(
                              label: 'place of residence'.tr,
                              hintText:
                                  "${controller.getGeneral['place_of_residence']}",
                              width: 310,
                              myController: controller.placeOfResidence,
                              textTyp: TextInputType.name,
                            ),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 5),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5),
                                      child: Text(
                                        "Gender".tr,
                                        style: TextStyle(
                                            color: AppColor.mainTextProfile,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Container(
                                        width: 190,
                                        height: 30,
                                        decoration: BoxDecoration(
                                          color: Color.fromARGB(
                                              255, 255, 222, 192),
                                          border: Border.all(
                                              color: const Color.fromARGB(
                                                  255, 8, 4, 2)),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              left: 0, right: 0),
                                          child:
                                              DropdownButtonFormField<String>(
                                            value: controller.getGeneral[
                                                            'gender'] ==
                                                        'Male'.tr ||
                                                    controller.getGeneral[
                                                            'gender'] ==
                                                        'Female'.tr
                                                ? controller
                                                    .getGeneral['gender']
                                                : null,
                                            onChanged: (newValue) {
                                              if (newValue != null) {
                                                if (newValue == 'Male'.tr ||
                                                    newValue == 'ذكر' ||
                                                    newValue == '男' ||
                                                    newValue == 'Homme' ||
                                                    newValue == 'Männlich' ||
                                                    newValue == 'पुरुष' ||
                                                    newValue == 'Мужчина' ||
                                                    newValue == 'Masculino') {
                                                  controller.getGeneral[
                                                      'gender'] = 'Male';
                                                  controller.gender.text =
                                                      'Male';
                                                } else if (newValue ==
                                                        'Female'.tr ||
                                                    newValue == 'أنثى' ||
                                                    newValue == '女' ||
                                                    newValue == 'Femme' ||
                                                    newValue == 'Weiblich' ||
                                                    newValue == 'महिला' ||
                                                    newValue == 'Женщина' ||
                                                    newValue == 'Femenino') {
                                                  controller.getGeneral[
                                                      'gender'] = 'Female';
                                                  controller.gender.text =
                                                      'Female';
                                                }
                                              }
                                              controller.update();
                                              print(
                                                  'Gender selected: ${controller.getGeneral['gender']}');
                                              print(
                                                  'gender is ${controller.gender}');
                                            },
                                            decoration: InputDecoration(
                                              hintText: 'Select Gender'.tr,
                                              hintStyle: TextStyle(
                                                  color: Colors.grey,
                                                  fontSize: 14),
                                              prefixIcon: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 0),
                                                child: Container(
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 10),
                                                        child: Icon(
                                                            Icons
                                                                .person_outline,
                                                            color: Colors.grey,
                                                            size: 20),
                                                      ),
                                                      Container(
                                                        height: 29,
                                                        width: 1,
                                                        child:
                                                            VerticalDivider(),
                                                      ),
                                                      SizedBox(width: 6),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              contentPadding:
                                                  EdgeInsets.symmetric(
                                                      vertical: 0,
                                                      horizontal: 0.0),
                                              border: OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(10)),
                                                borderSide: BorderSide(
                                                    color: AppColor.b),
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(10.0)),
                                                borderSide: BorderSide(
                                                    color: AppColor.b),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(10.0)),
                                                borderSide: BorderSide(
                                                    color: AppColor.b),
                                              ),
                                            ),
                                            items: <String>[
                                              'Male'.tr,
                                              'Female'.tr
                                            ].map<DropdownMenuItem<String>>(
                                                (String value) {
                                              return DropdownMenuItem<String>(
                                                value: value,
                                                child: Text(value,
                                                    style: TextStyle(
                                                        color: Colors.grey)),
                                              );
                                            }).toList(),
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please select a gender';
                                              }
                                              return null;
                                            },
                                          ),
                                          // child: DropdownButton<String>(
                                          //   icon: const Padding(
                                          //     padding: EdgeInsets.only(left: 95,),
                                          //     child: Icon(
                                          //         Icons.arrow_drop_down_sharp),
                                          //   ),
                                          //   underline: Container(
                                          //     color: AppColor.general,
                                          //   ),
                                          //   borderRadius:
                                          //       BorderRadius.circular(20),
                                          //   style: const TextStyle(
                                          //     color: AppColor.bluegrey,
                                          //   ),
                                          //   onChanged: (String? value) {
                                          //     controller.dropDownValue = value!;
                                          //     print(value);
                                          //   },
                                          //   value:
                                          //       controller.getGeneral['gender'],
                                          //   items: const [
                                          //     DropdownMenuItem<String>(
                                          //       value: 'Male',
                                          //       child: Text("Male"),
                                          //     ),
                                          //     DropdownMenuItem<String>(
                                          //       value: 'Female',
                                          //       child: Text("Female"),
                                          //     ),
                                          //   ],
                                          // ),
                                        )),
                                  ],
                                ),
                              ),
                              // Padding(
                              //   padding: const EdgeInsets.only(
                              //       top: 25, right: 18, left: 18),
                              //   child: InkWell(
                              //     onTap: () {
                              //       controller.saveGeneralData();
                              //     },
                              //     child: Container(
                              //       width: 100,
                              //       height: 35,
                              //       decoration: BoxDecoration(
                              //           borderRadius: BorderRadius.circular(20),
                              //           color: AppColor.chosenText),
                              //       child: Center(
                              //         child: Text(
                              //           "SAVE".tr,
                              //           style: TextStyle(
                              //               fontWeight: FontWeight.bold,
                              //               fontSize: 16,
                              //               color: AppColor.white),
                              //         ),
                              //       ),
                              //     ),
                              //   ),
                              // ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 25, right: 18, left: 18),
                                child: InkWell(
                                  onTap: () {
                                    // Perform validation checks
                                    if (controller.aboutMe.text.isEmpty) {
                                      // showCustomDialogWarning(
                                      //     'About Me cannot be empty.');
                                      controller.aboutMe.text =
                                          controller.getGeneral['about_me'];
                                      //return;
                                    }
                                    if (controller.birthDate.text.isEmpty) {
                                      // showCustomDialogWarning(
                                      //     'Birth Date cannot be empty.');
                                      controller.birthDate.text =
                                          controller.getGeneral['birth_date'];
                                    }
                                    if (controller
                                        .placeOfResidence.text.isEmpty) {
                                      // showCustomDialogWarning(
                                      //     'Place of Residence cannot be empty.');
                                      // return;
                                      controller.placeOfResidence.text =
                                          controller
                                              .getGeneral['place_of_residence'];
                                    }
                                    if (controller.gender.text.isEmpty) {
                                      // Assuming `dropDownValue` is replaced with `gender.text`
                                      // showCustomDialogWarning(
                                      //     'Gender must be selected.');
                                      // return;
                                      controller.gender.text =
                                          controller.getGeneral['gender'];
                                    }

                                    // If all validations pass, call the save function
                                    controller.saveGeneralData();
                                  },
                                  child: Container(
                                    width: 100,
                                    height: 35,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: AppColor.chosenText),
                                    child: Center(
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
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 19,
                          ),
                          Container(
                            color: Colors.grey[200],
                            width: double.infinity,
                            height: 5,
                          ),
                          const BottomProfile(),
                        ],
                      )),
            ),
          )
        ],
      ),
    );
  }
}
