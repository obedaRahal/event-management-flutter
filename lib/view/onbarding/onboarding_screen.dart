//import 'package:ecommerce_manegmeant_system/core/function/alert_exit-app.dart';
//import 'dart:js_util';

// ignore_for_file: library_private_types_in_public_api, prefer_const_constructors, prefer_const_literals_to_create_immutables, unnecessary_import, unused_local_variable, deprecated_member_use, unnecessary_const, avoid_print, sized_box_for_whitespace

import 'package:event_management/view/auth/login.dart';
import 'package:event_management/view/auth/register.dart';
import 'package:event_management/widgets/alert_exit-app.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
//import 'login.dart';
//import 'register.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({Key? key}) : super(key: key);

  @override
  _OnBoardingScreenState createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
   bool isLoginScreen = true; // Flag to switch between login and register

  void toggleScreen() {
    setState(() {
      isLoginScreen = !isLoginScreen; // Toggle between login and register
    });
  }
  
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
    //GoogleControllerImp controller = Get.put(GoogleControllerImp());
    return Scaffold(
      body: SingleChildScrollView(
        child: WillPopScope(
          onWillPop: AlertExitApp,
          child: Column(
            children: [
              //the image
              Image.asset(
                'assets/image/manwithtrumbet.png',
              ),

              SizedBox(
                height: 30,
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'FIND AND ORGANIZE EVENT IN ONE PLACE !'.tr,
                  style:
                      TextStyle(fontSize: 25, fontFamily: 'lemonmilkregular'),
                ),
              ),

              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'The events organizing app helps you manage and organize your events , makings your exeperinece more enjoyable and efficient.',
                  style: TextStyle(fontSize: 26, fontFamily: 'OleoScript',color: Colors.grey),
                ),
              ),
              const SizedBox(height: 25),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      showRegister();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 22, vertical: 8),
                      decoration: BoxDecoration(
                        color:
                            //isRegisterClicked
                            //?
                            const Color(0xffb97f60),
                        //: Colors.white,
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(color: const Color(0xffb97f60)),
                      ),
                      child: const Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Text(
                          'Register',
                          style: TextStyle(
                              color:
                                  //isRegisterClicked
                                  //?
                                  Colors.white,
                              //:
                              // const Color(0xffb97f60),
                              fontSize: 20),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  GestureDetector(
                    onTap: () {
                      showLogin();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 22, vertical: 8),
                      decoration: BoxDecoration(
                        color:
                            //isLoginClicked? const Color(0xffb97f60)
                            //:
                            Colors.white,
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(color: const Color(0xffb97f60)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Text(
                          'Log In',
                          style: TextStyle(
                              color:
                                  //isLoginClicked? Colors.white:
                                  const Color(0xffb97f60),
                              fontSize: 20),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
             
            ],
          ),
        ),
      ),
    );
  }
}
