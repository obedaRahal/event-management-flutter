// ignore_for_file: file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class MyCartData {
  Crud crud;
  MyCartData(this.crud);

  postToGetFoodByCat( String type,   ) async {
    var response = await crud.postDataAndGetListMap(AppLink.MyCart, {
      "type":type ,
      
    });
    return response.fold((l) => l, (r) => r);
  }


  postToGetFoodForHomeCard( String type,   ) async {
    var response = await crud.postDataAndGetListMap(AppLink.postToGetFoodForHomeCard, {
      "type":type ,
      
    });
    return response.fold((l) => l, (r) => r);
  }
  
  }