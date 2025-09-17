// ignore_for_file: unused_import, use_key_in_widget_constructors

import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/controller/auth/resPassContFolder/forgotPasswordController.dart';
import 'package:event_management/helper/validInput.dart';
import 'package:event_management/view/auth/forgotpassword/verifyEmail_screen.dart';
import 'package:event_management/widgets/widgetForAuth/custem_textformfiled.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class ForgotPasswordScreen extends StatefulWidget {
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    Get.put(ForgotPasswordControllerImpl());
    return Scaffold(
      backgroundColor: const Color(0xffededed),
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Get.back();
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
          child: Text('Forgot password'),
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
      body: GetBuilder<ForgotPasswordControllerImpl>(
        builder: (controller) => controller.statusRequest ==
                StatusRequest.loading
            ? Center(
                child: Image.asset('assets/gif/sendMail.gif', height: 200),
              )
            : SingleChildScrollView(
                child: Form(
                  key: controller.formState,
                  child: Column(
                      //mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                            height: 300,
                            width: 520,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 50, vertical: 24),
                            child: 
                            // Image.asset('assets/gif/mailsending.gif')
                            Stack(children: [
                              Container(
                                  child: Center(
                                      child: Image.asset(
                                'assets/gif/Vector.png',
                              ))),
                              Positioned(
                                top: -15,
                                left: 20,
                                child: Image.asset(
                                  'assets/gif/Sending Mail.gif',
                                  //height: 900,
                                  scale: 2,
                                ),
                              )
                            ])
                            ),
                        const Text(
                          'Please Enter Tour Email Address To \n       Receive a Verification Code',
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
                                  height: 60,
                                ),
                                const Padding(
                                  padding: EdgeInsets.only(right: 190),
                                  child: Text(
                                    'Email Address',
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
                                CustomTextFormField(
                                  textForm: "",
                                  icon: Icons.email_outlined,
                                  hint: "email@gmail.com",
                                  keyboardType: TextInputType.emailAddress,
                                  invisible: false,
                                  myController: controller.email,
                                  valid: (String? val) {
                                    return ValidInput(val!, 10, 100, "email");
                                  },
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                GestureDetector(
                                  onTap: () {
                                    //controller.goToVerfiyCode();
                                    ///Get.to(() => VerifyYourEmailScreen());
                                    controller.checkemail();
                                    print(
                                        'im in forgotpass screen ${controller.email}');
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(
                                        top: 10, left: 230, right: 20),

                                    //margin: EdgeInsets.symmetric(horizontal: 120),
                                    decoration: BoxDecoration(
                                      color: const Color(0xffb88067),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    //width: double.infinity,
                                    height: 60,
                                    child: const Center(
                                      child: Text(
                                        'Send',
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 20),
                                      ),
                                    ),
                                  ),
                                )
                              ]),
                        )
                      ]),
                ),
              ),
      ),
    );
  }
}
