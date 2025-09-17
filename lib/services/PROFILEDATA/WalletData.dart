import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';

class WalletData {
  Crud crud;
  WalletData(this.crud);

  getWallet( ) async {
    var response = await crud.getListOfMapMethod(AppLink.Wallet, 
      
    );
    return response.fold((l) => l, (r) => r);
  }
}