


import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class SearchFoodData {
  Crud crud;
  SearchFoodData(this.crud);
  getSearchFoodData(String? type, String? value) async {
    print('iam in food data type---${type}');
    print('iam in food data value---${value}');
    var response = await crud
        .postDataAndGetListMap(AppLink.search, {"search": value, "type": type});
    return response.fold((l) => l, (r) => r);
  }
}
