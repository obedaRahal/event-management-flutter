// ignore_for_file: unused_import, file_names, use_key_in_widget_constructors, avoid_unnecessary_containers, prefer_interpolation_to_compose_strings, avoid_print

import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/controller/auth/resPassContFolder/verifyEmailController.dart';
import 'package:event_management/view/auth/forgotpassword/newPassword_screen.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';

class VerifyYourEmailScreen extends StatefulWidget {
  @override
  State<VerifyYourEmailScreen> createState() => _VerifyYourEmailScreenState();
}

class _VerifyYourEmailScreenState extends State<VerifyYourEmailScreen> {
  OtpFieldController otpController = OtpFieldController();
  @override
  Widget build(BuildContext context) {
    Get.put(VerifyEmailControllerImpl());
    return Scaffold(
        backgroundColor: const Color(0xffededed),
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Get.back(closeOverlays: true);
              },
              icon: Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.grey.shade500,
                  size: 20,
                ),
              )),
          title: const Padding(
            padding: EdgeInsets.only(top: 24),
            child: Text('Verify Your Email'),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xffededed),
          titleTextStyle: const TextStyle(
              color: Color(
                0xff66270e,
              ),
              fontSize: 25,
              fontWeight: FontWeight.bold),
        ),
        body: GetBuilder<VerifyEmailControllerImpl>(
          builder: (controller) => controller.statusRequest ==
                  StatusRequest.loading
              ? Center(
                  child: Image.asset('assets/gif/sendMail.gif', height: 200),
                )
              : SingleChildScrollView(
                  child: SingleChildScrollView(
                    child: Column(
                        //mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                              height: 300,
                              //width: 420,
                              // ignore: prefer_const_constructors
                              padding: EdgeInsets.symmetric(
                                  horizontal: 40, vertical: 24),
                              child: Stack(children: [
                                Container(
                                    child: Center(
                                        child: Image.asset(
                                  'assets/gif/Vector.png',
                                ))),
                                Padding(
                                  padding: const EdgeInsets.only(
                                    left: 38,
                                  ),
                                  child: Image.asset(
                                    'assets/gif/Email Marketing (1).gif',
                                    height: 248,
                                  ),
                                )
                              ])),
                          const Text(
                            'Please Enter The Six Digit Code \n           Sent To Your Email.',
                            style: TextStyle(
                                color: Color(0xff967658),
                                fontSize: 17,
                                fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Container(
                            height: 382,
                            width: double.infinity,
                            //color: Colors.white,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25)),
                            child: Column(
                                //mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  const SizedBox(
                                    height: 80,
                                  ),
                                  const Padding(
                                    padding: EdgeInsets.only(right: 250),
                                    child: Text(
                                      'Enter Code',
                                      style: TextStyle(
                                        color: Color(
                                          0xff66270e,
                                        ),
                                        fontSize: 19,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                    child: Center(
                                      child: OTPTextField(
                                        controller: otpController,
                                        length: 6,
                                        width:
                                            MediaQuery.of(context).size.width,
                                        textFieldAlignment:
                                            MainAxisAlignment.spaceAround,
                                        fieldWidth: 50,
                                        fieldStyle: FieldStyle.box,
                                        outlineBorderRadius: 18,
                                        style: const TextStyle(fontSize: 20),
                                        onChanged: (pin) {
                                          print("Changed: " + pin);
                                        },
                                        onCompleted: (pin) {
                                          print("Completed: " + pin);
                                          //int pinInt = int.parse(pin);
                                          //controller.verifyCode = pinInt;
                                          //note here i wrote this to take the code from user and i want to pass it to next screen in newpasswordscreen
                                          //controller.verifyCode!=pin;
                                          controller.goToNewPasswordScreen(pin);
                                        },
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 20,
                                  ),
                                  // GestureDetector(
                                  //   onTap: () {
                                  //     //Get.to(page)
                                  //     Get.to(() => NewPasswordScreenScreen());
                                  //   },
                                  //   child: Container(
                                  //     margin:
                                  //         EdgeInsets.only(top: 10, left: 230, right: 20),

                                  //     //margin: EdgeInsets.symmetric(horizontal: 120),
                                  //     decoration: BoxDecoration(
                                  //       color: Color(0xffb88067),
                                  //       borderRadius: BorderRadius.circular(15),
                                  //     ),
                                  //     //width: double.infinity,
                                  //     height: 60,
                                  //     child: Center(
                                  //       child: Text(
                                  //         'Verify',
                                  //         style:
                                  //             TextStyle(color: Colors.white, fontSize: 20),
                                  //       ),
                                  //     ),
                                  //   ),
                                  // )
                                ]),
                          )
                        ]),
                  ),
                ),
        ));
  }
}
