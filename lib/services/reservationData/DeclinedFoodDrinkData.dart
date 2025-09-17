import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class DeclinedFoodDrinkData{
  Crud crud;
  DeclinedFoodDrinkData(this.crud);
  
  getData() async {
    var response = await crud.getMethod(AppLink.DeclinedFoodDrink);
    return response.fold((l) => l, (r) => r);
  }

  getAccData() async {
    var response = await crud.getListOfMapMethod(AppLink.DeclinedAccessory);
    return response.fold((l) => l, (r) => r);
  }
}