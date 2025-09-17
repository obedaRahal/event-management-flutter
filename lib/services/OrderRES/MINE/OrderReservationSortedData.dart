// ignore_for_file: file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class OrderReservationSortedData {
  Crud crud;
  OrderReservationSortedData(this.crud);

  postToGetOrderReserv( int type,   ) async {
    var response = await crud.postDataAndGetListMap(AppLink.OrderReservation, {
      "type":type ,
    });
    return response.fold((l) => l, (r) => r);
  }
  deleteEventData( int id   ) async {
    var response = await crud.deleteMethodById(AppLink.detailsDataEvent,id);
    return response.fold((l) => l, (r) => r);
  }
  }