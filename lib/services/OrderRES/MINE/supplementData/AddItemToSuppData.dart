
// ignore_for_file: non_constant_identifier_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class AddItemToSuppData {
  Crud crud;
  AddItemToSuppData(this.crud);

  postItem(int event_id,int item_id, String type, int quantity  ) async {
    var response = await crud.postDataAndGetListMap(AppLink.AddItemToSupp, {
      "event_id":event_id,
      "item_id":item_id ,
      "item_type":type ,
      "quantity":quantity
      
    });
    return response.fold((l) => l, (r) => r);
  }

   postItemAccessory(int item_id, String type, int quantity ,int locationId ) async {
    var response = await crud.postDataAndGetListMap(AppLink.AddItemToSupp, {
      "item_id":item_id ,
      "type":type ,
      "quantity":quantity,
      "location_id": locationId,
      
    });
    return response.fold((l) => l, (r) => r);
  }
  }