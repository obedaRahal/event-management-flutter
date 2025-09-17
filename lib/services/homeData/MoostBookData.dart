// ignore_for_file: avoid_print, file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class MoostBookData{
  Crud crud;
  MoostBookData(this.crud);
  
  Future getData() async {
    var response = await crud.getListOfMapMethod(AppLink.MoostBookData);
     print('im in responsebody and the response is $response');
    return response.fold((l) => l, (r) => r);
  }
}