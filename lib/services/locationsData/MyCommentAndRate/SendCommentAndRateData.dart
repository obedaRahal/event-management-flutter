// ignore_for_file: non_constant_identifier_names, duplicate_import, unused_import

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

// class SendCommentAndRateData {
//   Crud crud;
//   SendCommentAndRateData(this.crud);

//   postdata(int location_id, String comment, double rate) async {
//     var response = await crud.postData(
//         AppLink.SendCommentAndRate,
//         {
//           "location_id": location_id.toString(),
//           "comment": comment,
//           "rate": rate.toString(),
//         });
//     return response.fold((l) => l, (r) => r);
//   }
// }
import 'dart:convert';
import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class SendCommentAndRateData {
  Crud crud;
  SendCommentAndRateData(this.crud);

  Future postdataAll(int location_id, String comment, double rate) async {
    var response = await crud.postDataAndGetListMap(
      AppLink.SendCommentAndRate,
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
        await crud.postDataAndGetListMap(AppLink.SendCommentAndRate, {
      "location_id": location_id,
      "rate": rate,
    });
    return response.fold((l) => l, (r) => r);
  }

  Future postdataOnlyComment(int location_id, String comment) async {
    var response =
        await crud.postDataAndGetListMap(AppLink.SendCommentAndRate, {
      "location_id": location_id,
      "comment": comment,
    });
    return response.fold((l) => l, (r) => r);
  }
}
