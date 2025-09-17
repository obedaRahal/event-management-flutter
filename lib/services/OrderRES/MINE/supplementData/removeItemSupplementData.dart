// ignore_for_file: non_constant_identifier_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class RemoveItemSupplementData{
  Crud crud;
  RemoveItemSupplementData(this.crud);
  
  removeItem(int event_id ,int item_id ,String type) async {
    var response = await crud.postDataAndGetListMap(AppLink.removeItemFromSupplement ,{

      "event_id":event_id,
      "item_id":item_id,
      "item_type":type

    });
    return response.fold((l) => l, (r) => r);
  }

updateItem(int event_id ,int item_id ,String type,int quantity) async {
    var response = await crud.postDataAndGetListMap(AppLink.updateItemFromSupplement ,{

      "event_id":event_id,
      "item_id":item_id,
      "item_type":type,
      "quantity":quantity

    });
    return response.fold((l) => l, (r) => r);
  }
  
}