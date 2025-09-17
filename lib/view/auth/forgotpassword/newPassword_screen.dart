// ignore_for_file: prefer_const_constructors, unused_import, use_key_in_widget_constructors, file_names, avoid_unnecessary_containers

import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/controller/auth/resPassContFolder/newPasswordController.dart';
import 'package:event_management/helper/validInput.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';

class NewPasswordScreenScreen extends StatefulWidget {
  @override
  State<NewPasswordScreenScreen> createState() =>
      _NewPasswordScreenScreenState();
}

class _NewPasswordScreenScreenState extends State<NewPasswordScreenScreen> {
  @override
  Widget build(BuildContext context) {
    //NewPasswordControllerImpl controller =
    Get.put(NewPasswordControllerImpl());
    return Scaffold(
        backgroundColor: Color(0xffededed),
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
          title: Padding(
            padding: const EdgeInsets.only(top: 24),
            child: Text('Create New Password' ,style: TextStyle(fontSize: 24),),
          ),
          centerTitle: true,
          backgroundColor: Color(0xffededed),
          titleTextStyle: TextStyle(
              color: Color(
                0xff66270e,
              ),
              fontSize: 25,
              fontWeight: FontWeight.bold),
        ),
        body: GetBuilder<NewPasswordControllerImpl>(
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
                          SingleChildScrollView(
                            child: Container(
                                height: 300,
                                width: 420,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 50, vertical: 24),
                                child: Stack(children: [
                                  Container(
                                      child: Center(
                                          child: Image.asset(
                                    'assets/gif/Vector.png',
                                  ))),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      left: 28,
                                    ),
                                    child: Image.asset(
                                      'assets/gif/Singing Contract.gif',
                                      height: 250,
                                    ),
                                  )
                                ])),
                          ),
                          Text(
                            'Your New Password Must Be Diffrent \n     From Previously Used Password.',
                            style: TextStyle(
                                color: Color(0xff967658),
                                fontSize: 17,
                                fontWeight: FontWeight.w500),
                          ),
                          SizedBox(
                            height: 30,
                          ),
                          Container(
                            height: 382,
                            width: double.infinity,
                            //color: Colors.white,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25)),
                            child: SingleChildScrollView(
                              child: Column(
                                  //mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    SizedBox(
                                      height: 30,
                                    ),
                                    Padding(
                                      padding:
                                          const EdgeInsets.only(right: 190),
                                      child: Text(
                                        'New Password',
                                        style: TextStyle(
                                          color: Color(
                                            0xff66270e,
                                          ),
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      child: TextFormField(
                                        controller: controller.password,
                                        validator: validPassword,
                                        obscureText: controller.isshowPassword,
                                        decoration: InputDecoration(
                                          suffixIcon: IconButton(
                                            icon: Icon(Icons.visibility,
                                                color: Colors.grey),
                                            onPressed: () {
                                              controller.showPassword();
                                            },
                                          ),
                                          hintText: 'Enter new password',
                                          hintStyle: TextStyle(
                                              color: Colors.grey.shade400),
                                          //hintStyle: TextStyle(),

                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                              width: 2,
                                              color: AppColor.borderTextForm,
                                              style: BorderStyle.solid,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                              //width: 2,
                                              color: Colors.red,
                                              //style: BorderStyle.solid,
                                            ),
                                          ),

                                          disabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                              width: 1,
                                              color: AppColor.borderTextForm,
                                              style: BorderStyle.solid,
                                            ),
                                          ),

                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                              width: 1,
                                              color: AppColor.borderTextForm,
                                              style: BorderStyle.solid,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                              width: 1,
                                              color: AppColor.borderTextForm,
                                              style: BorderStyle.solid,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 15 ,
                                    ),
                                    Padding(
                                      padding:
                                          const EdgeInsets.only(right: 170),
                                      child: Text(
                                        'Confirm Password',
                                        style: TextStyle(
                                          color: Color(
                                            0xff66270e,
                                          ),
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20),
                                      child: TextFormField(
                                        controller: controller.rePassword,
                                        validator: validPassword,
                                        obscureText: controller.isshowPassword,
                                        decoration: InputDecoration(
                                          suffixIcon: IconButton(
                                            icon: Icon(Icons.visibility,
                                                color: Colors.grey),
                                            onPressed: () {
                                              controller.showPassword();
                                            },
                                          ),
                                          hintText: 'confirm new password',
                                          hintStyle: TextStyle(
                                              color: Colors.grey.shade400),
                                          //hintStyle: TextStyle(),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                              width: 1,
                                              color: AppColor.borderTextForm,
                                              style: BorderStyle.solid,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                              //width: 2,
                                              color: Colors.red,
                                              //style: BorderStyle.solid,
                                            ),
                                          ),

                                          disabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                              width: 1,
                                              color: AppColor.borderTextForm,
                                              style: BorderStyle.solid,
                                            ),
                                          ),

                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                              width: 1,
                                              color: AppColor.borderTextForm,
                                              style: BorderStyle.solid,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            borderSide: const BorderSide(
                                              width: 1,
                                              color: AppColor.borderTextForm,
                                              style: BorderStyle.solid,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        controller.resetPassword();
                                        //Get.to(page)
                                      },
                                      child: Container(
                                        margin: EdgeInsets.only(
                                            top: 0, left: 230, right: 20),

                                        //margin: EdgeInsets.symmetric(horizontal: 120),
                                        decoration: BoxDecoration(
                                          color: Color(0xffb88067),
                                          borderRadius:
                                              BorderRadius.circular(15),
                                        ),
                                        //width: double.infinity,
                                        height: 60,
                                        child: Center(
                                          child: Text(
                                            'Save',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 20),
                                          ),
                                        ),
                                      ),
                                    )
                                  ]),
                            ),
                          )
                        ]),
                  ),
                ),
        ));
  }
}
