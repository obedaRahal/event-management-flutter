import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class EventsData{
  Crud crud;
  EventsData(this.crud);
  
  Future getData() async {
    var response = await crud.getListOfMapMethod(AppLink.events);
     print('im in responsebody and the response is $response');
    return response.fold((l) => l, (r) => r);
  }
}