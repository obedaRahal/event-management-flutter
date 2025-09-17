
import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class SearchLocationData {
  Crud crud;
  SearchLocationData(this.crud);
  getSearchLocationData(String? type, String? value) async {
    print('iam in location data type---${type}');
    print('iam in food location value---${value}');
    var response = await crud
        .postDataAndGetListMap(AppLink.search, {"search": value, "type": type});
    return response.fold((l) => l, (r) => r);
  }
}
