



import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class SearchDrinkData {
  Crud crud;
  SearchDrinkData(this.crud);
  getSearchDrinkData(String? type, String? value) async {
    print('iam in drink data type---${type}');
    print('iam in drink data value---${value}');
    var response = await crud
        .postDataAndGetListMap(AppLink.search, {"search": value, "type": type});
    return response.fold((l) => l, (r) => r);
  }
}
