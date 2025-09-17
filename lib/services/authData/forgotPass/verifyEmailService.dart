// ignore_for_file: file_names, unused_local_variable

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class VerifyCodeEmailData {
  Crud crud;
  VerifyCodeEmailData(this.crud);
  postdata(String code) async {
    int pinInt = int.parse(code);
    var response = await crud.postData(AppLink.verifycode, {"code": code});
    return response.fold((l) => l, (r) => r);
  }
}
