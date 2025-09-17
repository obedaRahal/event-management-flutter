import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class AllCommentsData{

  Crud crud;
  AllCommentsData(this.crud);

  getdata(int Id,  ) async {
    var response = await crud.getListOfMapMethodById(AppLink.AllComments,Id);
    return response.fold((l) => l, (r) => r);
  }
}