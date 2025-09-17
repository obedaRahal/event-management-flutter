
import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class FavoriteData {
  Crud crud;
  FavoriteData(this.crud);
  getData() async {
    var response = await crud.getListOfMapMethod(AppLink.favorite);
    return response.fold((l) => l, (r) => r);
  }

  removeData(String id, String type) async {
    print(id);
    print(type);
    var response = await crud.postDataWithToken(AppLink.removeFavorite,
        {'favoritable_id': id, 'favoritable_type': type});
    return response.fold((l) => l, (r) => r);
  }
}
