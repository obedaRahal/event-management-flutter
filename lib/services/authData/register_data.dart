//import 'package:ecommerce_manegmeant_system/app_links.dart';
import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

//import '../../../../core/class/crud.dart';

class SignupData {
  Crud crud;
  SignupData(this.crud);
  postData(String fullName, String email, String password,
      String confirmPassword) async {
    print(666666666);
    var response = await crud.postData(
      AppLink.register,
      {
        "name": fullName,
        "email": email,
        "password": password,
        "password_confirmation": confirmPassword,
      },
    );
    return response.fold((l) => l, (r) => r);
  }
}
