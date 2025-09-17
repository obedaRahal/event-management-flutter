// ignore_for_file: file_names, non_constant_identifier_names, avoid_print

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class HostsData{
  Crud crud;
  HostsData(this.crud);
  
  Future getData(int Id) async {
    var response = await crud.getListOfMapMethodById(AppLink.hosts, Id);
     print('im in responsebody and the response is $response');
    return response.fold((l) => l, (r) => r);
  }

  //   Future fetchPicture(int Id) async {
  //   var response = await crud.getListOfMapMethodById(AppLink.hosts, Id!);
  //    print('im in responsebody and the response is $response');
  //   return response.fold((l) => l, (r) => r);
  // }
}