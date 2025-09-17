// import 'package:ecommerce_manegmeant_system/core/constatn/app_color.dart';
// import 'package:ecommerce_manegmeant_system/core/constatn/app_images.dart';
// import 'package:ecommerce_manegmeant_system/core/constatn/app_routes.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/widgets/widgetForAuth/costem_login_butten.dart';
import 'package:event_management/widgets/widgetForAuth/login_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

// import '../../../widget/aouth/costem_login_butten.dart';
// import '../../../widget/aouth/login_text.dart';

class SucsessRestPassword extends StatelessWidget {
  const SucsessRestPassword({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Padding(
                padding: EdgeInsets.all(30),
                // child: Image.asset(AppImage.sucsessRestPassword),
              ),
              const LoginLabelText(
                  text: 'Sucsess_Rest_Password', color: AppColor.chosenText),
              CostemLogin(
                text: '     Continue      ',
                onPressed: () {
                  Get.offNamed(AppRoutes.onboardingScreen);
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
