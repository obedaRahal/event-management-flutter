//import 'package:ecommerce_manegmeant_system/app_links.dart';
//import 'package:ecommerce_manegmeant_system/core/class/crud.dart';

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class VerifySignupData {
  Crud crud;
  VerifySignupData(this.crud);
  postData(String verifyCode) async {
    var response = await crud.postData(
      AppLink.veryfiCodeSignup,
      {
        //"email": email,
        "code": verifyCode,
      },
    );
    return response.fold((l) => l, (r) => r);
  }
}
