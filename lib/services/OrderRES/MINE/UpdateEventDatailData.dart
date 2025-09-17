// ignore_for_file: file_names, non_constant_identifier_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class UpdateEventSetailsData {
  Crud crud;
  UpdateEventSetailsData(this.crud);

  updateDetails(int event_id, String invitation_type, String description,
      String num_people_invited) async {
    var response = await crud.postDataAndGetListMap(AppLink.updateDetails, {
      "event_id": event_id,
      "invitation_type": invitation_type,
      "description": description,
      "num_people_invited": num_people_invited,
    });
    return response.fold((l) => l, (r) => r);
  }
}
