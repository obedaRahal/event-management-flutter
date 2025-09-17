
// ignore_for_file: non_constant_identifier_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class GetAllItemsForCartHomeData {
  Crud crud;
  GetAllItemsForCartHomeData(this.crud);

  postToGetAllFooddata( int type,   ) async {
    var response = await crud.postDataAndGetListMap(AppLink.postToGetAllFood, {
      "type":type ,
      
    });
    return response.fold((l) => l, (r) => r);
  }

   postToGetAllDrinkdata( int type ) async {
    var response = await crud.postDataAndGetListMap(AppLink.postToGetAllDrink, {
      "type":type ,
      
    });
    return response.fold((l) => l, (r) => r);
  }

  postToGetAllAccessorydata(int type ) async {
    var response = await crud.postDataAndGetListMap(AppLink.postToGetAllAccessory, {
      "type":type ,

      
    });
    return response.fold((l) => l, (r) => r);
  }
}
