// ignore_for_file: non_constant_identifier_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class GetCategoryData{

  Crud crud;
  GetCategoryData(this.crud);

  getFoodCategory(int Id  ) async {
    var response = await crud.getListOfMapMethodById(AppLink.foodCategory,Id);
    return response.fold((l) => l, (r) => r);
  }

  getDrinkCategory(int Id  ) async {
    var response = await crud.getListOfMapMethodById(AppLink.drinkCategory,Id);
    return response.fold((l) => l, (r) => r);
  }

  getAccessoryCategory(int Id  ) async {
    var response = await crud.getListOfMapMethodById(AppLink.accessoryCategory,Id);
    return response.fold((l) => l, (r) => r);
  }

  // getdataDrinkStep(int Id  ) async {
  //   var response = await crud.getListOfMapMethodById(AppLink.DrinkStab,Id);
  //   return response.fold((l) => l, (r) => r);
  // }

  // getdataAccessoryStep(int Id1,int Id2  ) async {
  //   var response = await crud.getListOfMapMethodByTowId(AppLink.AccessoryStep,Id1,Id2);
  //   return response.fold((l) => l, (r) => r);
  // }

}