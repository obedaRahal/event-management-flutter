// ignore_for_file: file_names, non_constant_identifier_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class RemoveItemData{
  Crud crud;
  RemoveItemData(this.crud);
  
  delData(int item_id ,String type) async {
    var response = await crud.postDataAndGetListMap(AppLink.removeItemFromCart ,{
      "item_id":item_id,
      "type":type

    });
    return response.fold((l) => l, (r) => r);
  }


  delDataButAccessory(int item_id ,String type,int locatId) async {
    var response = await crud.postDataAndGetListMap(AppLink.removeItemFromCart ,{
      "item_id":item_id,
      "type":type,
      "location_id":locatId,

    });
    return response.fold((l) => l, (r) => r);
  }
}