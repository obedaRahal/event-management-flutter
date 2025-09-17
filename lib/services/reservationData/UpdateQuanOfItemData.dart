// ignore_for_file: file_names, non_constant_identifier_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class UpdateItemData{
  Crud crud;
  UpdateItemData(this.crud);
  
  UpdateItem(int item_id ,String type ,int quantity) async {
    var response = await crud.postDataAndGetListMap(AppLink.updateItemQuan ,{
      "item_id":item_id,
      "type":type,
      "quantity":quantity,

    });
    return response.fold((l) => l, (r) => r);
  }

  UpdateItemButAccessory(int item_id ,String type ,int quantity , int selectedLocationId) async {
    var response = await crud.postDataAndGetListMap(AppLink.updateItemQuan ,{
      "item_id":item_id,
      "type":type,
      "quantity":quantity,
      "location_id":selectedLocationId,
    });
    return response.fold((l) => l, (r) => r);
  }
}