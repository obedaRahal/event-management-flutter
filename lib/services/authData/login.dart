//import 'package:ecommerce_manegmeant_system/app_links.dart';
import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

//import '../../../../core/class/crud.dart';

class LoginData {
  Crud crud;
  LoginData(this.crud);
  postData(
    String email,
    String password,
  ) async {
    var response = await crud.postData(
      AppLink.login,
      {
        "email": email,
        "password": password,
      },
    );
    return response.fold((l) => l, (r) => r);
  }
}
