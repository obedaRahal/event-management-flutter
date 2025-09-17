// ignore_for_file: file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class LocationStatisticData{
  Crud crud;
  LocationStatisticData(this.crud);
  
  // ignore: non_constant_identifier_names
  getData(int Id) async {
    var response = await crud.getMethodById(AppLink.locationstatistic, Id);
    return response.fold((l) => l, (r) => r);
  }
}