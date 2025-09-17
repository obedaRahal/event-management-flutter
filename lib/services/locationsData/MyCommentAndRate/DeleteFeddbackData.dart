// ignore_for_file: file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class DeleteFeedBackData{
  Crud crud;
  DeleteFeedBackData(this.crud);
  
  delData(int id) async {
    var response = await crud.deleteMethodById(AppLink.DeleteFeedback ,id);
    return response.fold((l) => l, (r) => r);
  }
}