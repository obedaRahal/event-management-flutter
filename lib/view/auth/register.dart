//import 'package:ecommerce_manegmeant_system/controller/aouth_controller/register_controller.dart';
//import 'package:ecommerce_manegmeant_system/core/constatn/app_color.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/auth/register_controller.dart';
import 'package:event_management/helper/validInput.dart';
import 'package:event_management/view/auth/login.dart';
import 'package:event_management/widgets/widgetForAuth/custem_textformfiled.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

// import '../../../core/function/validatore.dart';
// import '../../widget/aouth/custem_textformfiled.dart';

class Register extends StatefulWidget {
  const Register({Key? key}) : super(key: key);

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  void showRegister() {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      context: context,
      builder: (_) {
        return ClipRRect(
            borderRadius: BorderRadius.circular(30), child: const Register());
      },
    );
  }

  void showLogin() {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      context: context,
      builder: (_) {
        return ClipRRect(
            borderRadius: BorderRadius.circular(16), child: const Login());
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Get.put((RegisterControllerImp()));
    return SafeArea(
      child: Scaffold(
          body: GetBuilder<RegisterControllerImp>(
        builder: (controller) => controller.statusRequest ==
                StatusRequest.loading
            ? Center(
                child: Image.asset('assets/gif/sendMail.gif', height: 200),
              )
            : SingleChildScrollView(
                child: Form(
                  key: controller.formState,
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      Center(
                        child: Container(
                          width: 30,
                          height: 6,
                          decoration: BoxDecoration(
                            color: AppColor.butten,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "          Create Account",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: AppColor.chosenText),
                              ),
                              const SizedBox(
                                height: 8,
                              ),
                              Row(
                                children: [
                                  SizedBox(width: 50),
                                  Container(
                                    width: 110,
                                    height: 3,
                                    decoration: BoxDecoration(
                                      color: AppColor.chosenText,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.pop(context);
                              showLogin();
                            },
                            child: Text(
                              "                 Login            ",
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: AppColor.text1),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 20),
                      CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 2, 100, "username");
                        },
                        myController: controller.username,
                        textForm: 'Full Name',
                        icon: Icons.person_outline,
                        hint: 'Enter your full name',
                        keyboardType: TextInputType.text,
                        invisible: false,
                      ),
                      CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 10, 100, "email");
                        },
                        myController: controller.email,
                        textForm: 'Email address',
                        icon: Icons.email_outlined,
                        hint: 'email@gmail.com',
                        keyboardType: TextInputType.emailAddress,
                        invisible: false,
                      ),
                      CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 5, 50, "password");
                        },
                        myController: controller.password,
                        textForm: 'password',
                        icon: Icons.visibility,
                        hint: 'Enter your password',
                        keyboardType: TextInputType.text,
                        invisible: false,
                      ),
                      CustomTextFormField(
                        valid: (String? val) {
                          return ValidInput(val!, 5, 50, "password");
                        },
                        myController: controller.confirmPassword,
                        textForm: 'confirm password',
                        icon: Icons.visibility,
                        hint: 'confirm your password',
                        keyboardType: TextInputType.text,
                        invisible: false,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Column(
                        children: [
                          InkWell(
                            onTap: () {
                              controller.signup();
                            },
                            child: Container(
                              width: 200,
                              height: 50,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  color: AppColor.chosenButten),
                              child: const Center(
                                child: Text(
                                  "Registration",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: AppColor.white),
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
      )),
    );
  }
}
