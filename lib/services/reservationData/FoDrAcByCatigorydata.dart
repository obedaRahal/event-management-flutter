
// ignore_for_file: non_constant_identifier_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class FoDrAcByCatigorydata {
  Crud crud;
  FoDrAcByCatigorydata(this.crud);

  postToGetFoodByCat(int category_id, int type,   ) async {
    var response = await crud.postDataAndGetListMap(AppLink.getFoodByCat, {
      "category_id":category_id ,
      "type":type ,
      
    });
    return response.fold((l) => l, (r) => r);
  }

   postToGetDrinkByCat(int category_id, int type ) async {
    var response = await crud.postDataAndGetListMap(AppLink.getDrinkByCat, {
      "category_id":category_id ,
      "type":type ,
      
    });
    return response.fold((l) => l, (r) => r);
  }

  postToGetAccByCat(int category_id, int type,int Locationid  ) async {
    var response = await crud.postDataAndGetListMap(AppLink.getAccesoryByCat, {
      "category_id":category_id ,
      "type":type ,
      'location_id':Locationid,

      
    });
    return response.fold((l) => l, (r) => r);
  }
}
