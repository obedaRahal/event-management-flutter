// ignore_for_file: file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class CountData{
  Crud crud;
  CountData(this.crud);
  
  getData() async {
    var response = await crud.getMethod(AppLink.count);
    return response.fold((l) => l, (r) => r);
  }


  GetNumOfNotification() async {
    var response = await crud.getMethod(AppLink.numOfNotification);
    return response.fold((l) => l, (r) => r);
  }
}