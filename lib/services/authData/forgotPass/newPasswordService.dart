import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class NewPasswordData {
  Crud crud;
  NewPasswordData(this.crud);

  postdata(String code, String password, String password_confirmation) async {
    var response = await crud.postData(AppLink.newPassword, {
      "code": code,
      "password": password,
      "password_confirmation": password_confirmation,
    });
    return response.fold((l) => l, (r) => r);
  }
}
