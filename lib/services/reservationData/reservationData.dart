// ignore_for_file: non_constant_identifier_names, file_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class ReservationData {
  Crud crud;
  ReservationData(this.crud);

  Future postdata(
    int location_id,
    String date,
    String description,
    String start_time,
    String end_time,
    String num_people_invited,
    String invitation_type,
    int selectedEventId
    
    ) async {
    var response = await crud.postDataAndGetListMap(
      AppLink.ReservationDetail,
      {
        "location_id": location_id,
        "date": date,
        "description":description ,
        "start_time":start_time ,
        "end_time":end_time ,
        "num_people_invited":num_people_invited ,
        "invitation_type":invitation_type ,
        "main_event_id":selectedEventId ,
      },
    );
    return response.fold((l) => l, (r) => r);
  }
}
