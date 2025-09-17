// ignore_for_file: non_constant_identifier_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class AllLocationsData{

  Crud crud;
  AllLocationsData(this.crud);

  postdata(int host_id, String governorate, ) async {
    var response = await crud.postDataAndGetListMap(AppLink.AllLocations, {
      "host_id": host_id,
      "governorate": governorate,
    });
    return response.fold((l) => l, (r) => r);
  }

  postOnlyGovernoratedata( String governorate, ) async {
    var response = await crud.postDataAndGetListMap(AppLink.AllLocationsForCardHome, {
      //"host_id": host_id,
      "governorate": governorate,
    });
    return response.fold((l) => l, (r) => r);
  }
}
