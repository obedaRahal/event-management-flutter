// ignore_for_file: file_names, non_constant_identifier_names

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class UpdateFeedbackData {
  Crud crud;
  UpdateFeedbackData(this.crud);

  Future postdataAll(int location_id, String comment, double rate) async {
    var response = await crud.postDataAndGetListMap(
      AppLink.UpdateFeedback,
      {
        "location_id": location_id,
        "comment": comment,
        "rate": rate.toInt(),
      },
    );
    return response.fold((l) => l, (r) => r);
  }

  Future postdataOnltRate(int location_id, double rate) async {
    var response =
        await crud.postDataAndGetListMap(AppLink.UpdateFeedback, {
      "location_id": location_id,
      "rate": rate,
    });
    return response.fold((l) => l, (r) => r);
  }

  Future postdataOnlyComment(int location_id, String comment) async {
    var response =
        await crud.postDataAndGetListMap(AppLink.UpdateFeedback, {
      "location_id": location_id,
      "comment": comment,
    });
    return response.fold((l) => l, (r) => r);
  }
}
