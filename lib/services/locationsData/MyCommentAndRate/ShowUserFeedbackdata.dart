// ignore_for_file: file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class ShowUserFeedbackData{
  Crud crud;
  ShowUserFeedbackData(this.crud);
  
  getData(int id) async {
    var response = await crud.getMethodById(AppLink.ShowUserFeedback ,id);
    return response.fold((l) => l, (r) => r);
  }
}