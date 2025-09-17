import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class ForgotpasswordData {
  Crud crud;
  ForgotpasswordData(this.crud) ;
  
    postdata(String email) async {
      var response = await crud.postData(
          AppLink.forgotpassword, {"email": email});
      return response.fold((l) => l, (r) => r);
    }
  }
