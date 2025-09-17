import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class ProfileImageData {
  Crud crud;
  ProfileImageData(this.crud);
  postImageData(puckedImage) async {
    var response = await crud.postDataWithToken(
        AppLink.profilePitcher, {"profile_picture": puckedImage});
    return response.fold((l) => l, (r) => r);
  }
}
