//import 'package:ecommerce_manegmeant_system/controller/aouth_controller/login_controller.dart';
//import 'package:ecommerce_manegmeant_system/view/screen/auth/register.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/auth/login_controller.dart';
import 'package:event_management/helper/validInput.dart';
import 'package:event_management/view/auth/register.dart';
import 'package:event_management/widgets/widgetForAuth/custem_textformfiled.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
//import '../../../core/constatn/app_color.dart';
//import '../../../core/function/validatore.dart';
//import '../../widget/aouth/custem_textformfiled.dart';
//import 'onboarding_screen.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {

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
     Get.put((LoginControllerImp()));
    return Scaffold(
      body: 
      GetBuilder<LoginControllerImp>(
        
        builder: (controller) => controller.statusRequest ==
                StatusRequest.loading
            ? Center(
                child: Image.asset('assets/gif/sendMail.gif', height: 200),
              )
            :
      Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(100)),
        child: SingleChildScrollView(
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
                        InkWell(
                          onTap: () {
                            //
                            Navigator.pop(context);
                            showRegister();
                          },
                          child: const Text(
                          "          Create Account",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: AppColor.text1),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(left: 22),
                          child: Text(
                      "        Login            ",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: AppColor.chosenText),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: 65,
                          height: 3,
                          decoration: BoxDecoration(
                            color: AppColor.chosenText,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 20),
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
                    return ValidInput(val!, 5, 100, "password");
                  },
                  myController: controller.password,
                  textForm: 'password',
                  icon: Icons.visibility,
                  hint: 'Enter your password',
                  keyboardType: TextInputType.text,
                  invisible: true,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        controller.gotoForgetPassword();
                      },
                      child: const Text(
                        "Forget Password ?          ",
                        style: TextStyle(
                          //fontSize: 15,
                            color: AppColor.chosenText,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 40,
                ),
                Column(
                  children: [
                    InkWell(
                      onTap: () {
                        controller.login1();
                      },
                      child: Container(
                        width: 200,
                        height: 50,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: AppColor.chosenButten),
                        child: const Center(
                          child: Text(
                            "Login",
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
      ),
      )
    );
  }
}
