
import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class PostCurrencyData {
  Crud crud;
  PostCurrencyData(this.crud);
  postDataCurrency(currency) async {
    print(currency);
    var response = await crud.postDataAndGetListMap(
      AppLink.updateCurrency,
      {'preferred_currency': currency},
    );
    return response.fold((l) => l, (r) => r);
  }

  getLang() async {
    var response = await crud.getMethod(
      AppLink.getCurrency,
    );
    return response.fold((l) => l, (r) => r);
  }
}
