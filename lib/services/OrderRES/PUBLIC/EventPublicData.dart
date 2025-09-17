// ignore_for_file: file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class EventPublicData{
  Crud crud;
  EventPublicData(this.crud);
  
  
  detailsPUBLICData(int id) async {
    var response = await crud.getMethodById(AppLink.getDetailsPublic,id);
    return response.fold((l) => l, (r) => r);
  }

  getFoodSupplementPublic(int id) async {
    var response = await crud.getListOfMapMethodById(AppLink.getFoodSupplementPublic,id);
    return response.fold((l) => l, (r) => r);
  }


  getDrinkSupplementPublic(int id) async {
    var response = await crud.getListOfMapMethodById(AppLink.getDrinkSupplementPublic,id);
    return response.fold((l) => l, (r) => r);
  }

  getAccessorySupplementPublic(int id) async {
    var response = await crud.getListOfMapMethodById(AppLink.getAccessorySupplementPublic,id);
    return response.fold((l) => l, (r) => r);
  }
  
  
  joinPublicEvent(int id) async {
    var response = await crud.getMethodById(AppLink.joinPublicEvent,id);
    return response.fold((l) => l, (r) => r);
  }

  
  
}

