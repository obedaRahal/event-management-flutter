import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class RatingData{
  Crud crud;
  RatingData(this.crud);
  
  getRatingData() async {
    var response = await crud.getMethod(AppLink.getRating);
    return response.fold((l) => l, (r) => r);
  }

   Future updateRate(double rate) async {
    var response = await crud.postDataAndGetListMap(
      AppLink.updateRate,
      {
        "rate": rate,
       
      },
    );
    return response.fold((l) => l, (r) => r);
  }

  Future deleteRate(int rateId) async {
    var response = await crud.deleteMethodById(
      AppLink.deleteRate,
      rateId
    );
    return response.fold((l) => l, (r) => r);
  }
}