import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class PrivacyDataRem {
  Crud crud;
  PrivacyDataRem(this.crud);
  postData(
      String name, String email, String phoneNumber, String password) async {
    print(666666666);
    print(name);
    print(email);
    print(phoneNumber);
    print(password);
    var response = await crud.postDataWithToken(
      AppLink.privacy,
      {
        "name": name,
        "email": email,
        "phone_number": phoneNumber,
        "password": password,
      },
    );
    return response.fold((l) => l, (r) => r);
  }

  getData() async {
    var response = await crud.getMethod(AppLink.privacy);
    return response.fold((l) => l, (r) => r);
  }
}
