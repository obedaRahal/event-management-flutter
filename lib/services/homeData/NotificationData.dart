// ignore_for_file: file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class NotificationData {
  Crud crud;
  NotificationData(this.crud);

  getListNotification(  ) async {
    var response = await crud.getListOfMapMethod(AppLink.getNotifications, 
     );
    return response.fold((l) => l, (r) => r);
  }
  
  }