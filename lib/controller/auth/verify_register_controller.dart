//import 'package:ecommerce_manegmeant_system/core/class/statuse_request.dart';
//import 'package:ecommerce_manegmeant_system/core/constatn/app_routes.dart';
// ignore_for_file: avoid_print

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/helper/TOKEN.dart';
import 'package:event_management/routes.dart';
import 'package:event_management/services/authData/verifycode_signup_data.dart';
import 'package:event_management/widgets/dialogWarning.dart';
import 'package:get/get.dart';

abstract class VerifyRegisterController extends GetxController {
  goToSucsessRegister(String verifyCode);
  checkEmail();
}

class VerifyRegisterControllerImp extends VerifyRegisterController {
  VerifySignupData verifySignupData = VerifySignupData(Get.find());

  StatusRequest? statusRequest;
  String? email;

  @override
  checkEmail() {
      }

  @override
  goToSucsessRegister(verifyCode) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await verifySignupData.postData(verifyCode);
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      if (response["status_code"] == 200||response["status_code"] == 201) {
        await saveToken(response["token"]);
          print('im in log in in 200 and token is ${response["token"]}');
        // data.addAll(response["data"]);
        Get.offNamed(AppRoutes.NavBar);
      } else {
        statusRequest == StatusRequest.failure;
        showCustomDialogWarning(response['error']);
      }
      update();
    }
  }

  @override
  void onInit() {
    //email = Get.arguments["email"];
    super.onInit();
  }
}
