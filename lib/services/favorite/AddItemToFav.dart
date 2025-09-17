// ignore_for_file: non_constant_identifier_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class AddItemToFavData {
  Crud crud;
  AddItemToFavData(this.crud);

  postItemTofav(int item_id, String type) async {
    var response = await crud.postDataAndGetListMap(AppLink.AddItemToFav, {
      "favoritable_id": item_id,
      "favoritable_type": type,
    });

    return response.fold((l) => l, (r) => r);
  }

  postToRemoveItemrromfav(int item_id, String type) async {
    var response = await crud.postDataAndGetListMap(AppLink.RemoveItemFromFav, {
      "favoritable_id": item_id,
      "favoritable_type": type,
    });

    return response.fold((l) => l, (r) => r);
  }
}
