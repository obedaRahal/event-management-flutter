// ignore_for_file: non_constant_identifier_names, camel_case_types

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class AddFoodAndDrinkToEventData{

  Crud crud;
  AddFoodAndDrinkToEventData(this.crud);

  postFoDrdata(int event_id,  ) async {
    var response = await crud.postDataAndGetMapByIdUrl(AppLink.addFoodAndDrinkToEvent,
    event_id ,'food&drinks' 
    );
    return response.fold((l) => l, (r) => r);
  }

  postAccesdata(int event_id,  ) async {
    var response = await crud.postDataAndGetMapByIdUrl(AppLink.addAccessoryToEvent,
    event_id ,'accessories' 
    );
    return response.fold((l) => l, (r) => r);
  }
}
