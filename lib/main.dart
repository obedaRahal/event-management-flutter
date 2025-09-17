// ignore_for_file: unused_import

import 'package:event_management/binding/initialBindings.dart';
import 'package:event_management/localization/changelocal.dart';
import 'package:event_management/localization/transilation.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/services/service.dart';
import 'package:event_management/view/auth/forgotpassword/forgotpassword_screen.dart';
import 'package:event_management/view/auth/forgotpassword/newPassword_screen.dart';
import 'package:event_management/view/auth/forgotpassword/verifyEmail_screen.dart';
import 'package:event_management/view/logo_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() async
{
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  runApp(const EventManagementSystem());
}
class EventManagementSystem extends StatefulWidget {

  const EventManagementSystem({super.key});

  @override
  State<EventManagementSystem> createState() => _EventManagementSystemState();
}

class _EventManagementSystemState extends State<EventManagementSystem> {
  LocaleController controller = Get.put(LocaleController());
  
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
       locale: controller.language,
        translations: MyTransilation(),
       initialBinding: InitialBindings(),
      //initialRoute: ,
      getPages: routes,
      //initialRoute: 'ForgotPasswordScreen',
      
    );
    
  }
}