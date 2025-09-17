// ignore_for_file: avoid_print

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class GovernorateData {
  Crud crud;
  GovernorateData(this.crud);

  Future getData() async {
    var response = await crud.getListOfStrings(AppLink.Governorate);
    print('im in responsebody and the response is $response');
    return response.fold((l) => l, (r) => r);
  }
}
