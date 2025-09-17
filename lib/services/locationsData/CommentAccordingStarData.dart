import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class CommentAccordingStarData{

  Crud crud;
  CommentAccordingStarData(this.crud);

  postdata(int location_id, int rate, ) async {
    var response = await crud.postDataAndGetListMap(AppLink.CommentAccordingStar, {
      "location_id": location_id,
      "rate": rate,
    });
    return response.fold((l) => l, (r) => r);
  }
}