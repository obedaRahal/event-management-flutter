// ignore_for_file: file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class SupplementsData{
  Crud crud;
  SupplementsData(this.crud);
  
  getDrinkSupplemData(int id,String complementOfURL) async {
    var response = await crud.getMethodByIdAndComplementOfURL(AppLink.detailsDataEvent,id,complementOfURL);
    return response.fold((l) => l, (r) => r);
  }

  getFoodSupplemData(int id,String complementOfURL) async {
    var response = await crud.getMethodByIdAndComplementOfURL(AppLink.detailsDataEvent,id,complementOfURL);
    return response.fold((l) => l, (r) => r);
  }

  getAccessorySupplemData(int id,String complementOfURL) async {
    var response = await crud.getMethodByIdAndComplementOfURL(AppLink.detailsDataEvent,id,complementOfURL);
    return response.fold((l) => l, (r) => r);
  }
}