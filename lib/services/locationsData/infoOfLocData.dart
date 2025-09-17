// ignore_for_file: file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class InfoOfLOcationData{
  Crud crud;
  InfoOfLOcationData(this.crud);
  
  getData(int Id) async {
    var response = await crud.getMethodById(AppLink.InfoOfLocation, Id);
    return response.fold((l) => l, (r) => r);
  }
}