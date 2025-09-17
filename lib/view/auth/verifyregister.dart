// import 'package:event_management/Screens/forgotpassword/newPassword_screen.dart';
// ignore_for_file: prefer_const_constructors, prefer_interpolation_to_compose_strings, avoid_print, unused_import, use_key_in_widget_constructors

import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/auth/verify_register_controller.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';

// import '../../../controller/aouth_controller/verify_register_controller.dart';
// import '../../../controller/aouth_controller/forget_password_controller/veryfi_rest_password_controller.dart';

class VerifyRegister extends StatefulWidget {
  @override
  State<VerifyRegister> createState() => _VerifyRegisterState();
}

class _VerifyRegisterState extends State<VerifyRegister> {
  OtpFieldController otpController = OtpFieldController();

  @override
  Widget build(BuildContext context) {
    Get.put(VerifyRegisterControllerImp());
    return ClipRRect(
      
          borderRadius: BorderRadius.circular(16),
      child: Scaffold(
          body: GetBuilder<VerifyRegisterControllerImp>(
        builder: (controller) => controller.statusRequest == StatusRequest.loading
            ? Center(
                child: Image.asset('assets/gif/sendMail.gif', height: 200),
              )
            : SingleChildScrollView(
                child: SingleChildScrollView(
                  child: Column(
                    //mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                  Container(
                    width: 70,
                    height: 5,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: AppColor.bluegrey),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Get.back(closeOverlays: true);
                        },
                        icon: const Icon(
                          Icons.arrow_back_ios,
                          color: AppColor.bluegrey,
                        ),
                      ),
                      const SizedBox(
                        width: 40,
                      ),
                      const Text(
                        "Verify Your Email",
                        style: TextStyle(
                            color: Color(
                              0xff66270e,
                            ),
                            fontSize: 25,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                  const Text(
                    'Please Enter The Six Digit Code \n           Sent To Your Email.',
                    style: TextStyle(
                        color: Color(0xff967658),
                        fontSize: 17,
                        fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const SizedBox(
                    height: 80,
                  ),
                  const Padding(
                    padding: EdgeInsets.only(right: 250),
                    child: Padding(
                      padding: EdgeInsets.only(left: 5),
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
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: Center(
                                child: OTPTextField(
                                  controller: otpController,
                                  length: 6,
                                  width: MediaQuery.of(context).size.width,
                                  textFieldAlignment:
                                      MainAxisAlignment.spaceAround,
                                  fieldWidth: 50,
                                  fieldStyle: FieldStyle.box,
                                  outlineBorderRadius: 18,
                                  style: TextStyle(fontSize: 20),
                                  onChanged: (pin) {
                                    print("Changed: " + pin);
                                  },
                                  onCompleted: (String verifyCode) {
                                    controller.goToSucsessRegister(verifyCode);
                                  },
                                ),
                                
                              ),
                            ),
                  const SizedBox(
                    height: 20,
                  ),
                ],
                  ),
                ),
              ),
      )),
    );
  }
}
