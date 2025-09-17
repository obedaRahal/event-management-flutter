
import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class HistoryData {
  Crud crud;
  HistoryData(this.crud);
  getHistoryData() async {
    var response = await crud.getListOfMapMethod(AppLink.searchHistory);
    return response.fold((l) => l, (r) => r);
  }

  deleteHistoryData() async {
    var response = await crud.deleteMethod(AppLink.deleteSearchHistory);
    return response.fold((l) => l, (r) => r);
  }

  deleteHistoryDataById(int id) async {
    print('deleteHistoryDataById data remote');
    var response =
        await crud.deleteMethodById(AppLink.deleteSearchHistoryById, id);
    return response.fold((l) => l, (r) => r);
  }
}
