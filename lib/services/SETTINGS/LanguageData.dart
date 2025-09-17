
import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class PotLanguageData {
  Crud crud;
  PotLanguageData(this.crud);
  postDataLang(langType) async {
    print(langType);
    var response = await crud.postDataAndGetListMap(
      AppLink.updateLanguage,
      {'preferred_language': langType},
    );
    return response.fold((l) => l, (r) => r);
  }

  getLang() async {
    var response = await crud.getMethod(
      AppLink.getLanguage,
    );
    return response.fold((l) => l, (r) => r);
  }
}