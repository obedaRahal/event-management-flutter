import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class SearchAccessoryData {
  Crud crud;
  SearchAccessoryData(this.crud);
  getSearchAccessoryData(String? type, String? value) async {
    print('iam in accessory data type---${type}');
    print('iam in accessory data value---${value}');
    var response = await crud
        .postDataAndGetListMap(AppLink.search, {"search": value, "type": type});
    return response.fold((l) => l, (r) => r);
  }
}
