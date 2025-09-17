
import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class GeneralDataRem {
  Crud crud;
  GeneralDataRem(this.crud);
  postData(String aboutMe, String birthDate, String placeOfResidence,
      String gender) async {
    print('iam im general data');
    print(aboutMe);
    print(birthDate);
    print(placeOfResidence);
    print(gender);
    var response = await crud.postDataWithToken(
      AppLink.general,
      {
        "about_me": aboutMe,
        "birth_date": birthDate,
        "place_of_residence": placeOfResidence,
        "gender": gender,
      },
    );
    return response.fold((l) => l, (r) => r);
  }

  getData() async {
    var response = await crud.getMethod(AppLink.general);
    return response.fold((l) => l, (r) => r);
  }
}
