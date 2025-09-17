import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';



class LogoutData {
  Crud crud;
  LogoutData(this.crud);
  logOut(String token) async {
    var response =
        await crud.postDataAndGetListMap(AppLink.logOut, {"token": token});
    return response.fold((l) => l, (r) => r);
  }

  deletAcountData() async {
    print('dellet acount data');
    var response = await crud.deleteMethod(AppLink.deletAcount);
    return response.fold((l) => l, (r) => r);
  }
}
