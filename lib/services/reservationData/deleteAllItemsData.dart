// ignore_for_file: file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class DeleteAllItemsData{
  Crud crud;
  DeleteAllItemsData(this.crud);
  
  delData() async {
    var response = await crud.deleteMethod(AppLink.DeleateAllitems );
    return response.fold((l) => l, (r) => r);
  }
}