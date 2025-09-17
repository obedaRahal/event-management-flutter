import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/model/forSETTINGS/WalletModel.dart';
import 'package:event_management/services/PROFILEDATA/WalletData.dart';
import 'package:get/get.dart';

abstract class WalletController extends GetxController {}

class WalletControllerImpl extends WalletController {
  String balance = '';
  StatusRequest? statusRequest;

  WalletData walletData = WalletData(Get.find());
  WalletModel? walletModel;
  List<WalletModel> walletList = [];

  getListOfWallet() async {
    statusRequest = StatusRequest.loading;
    update(['CartList']);  
    var response = await walletData.getWallet();
    print("==========getListOfWallet========== Controller $response ");
    statusRequest = handlingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['charges'] is List) {
        print(statusRequest);
        balance = response['balance'];
        //TotalItems = response['total_Items'];
        walletList = (response['charges'] as List)
            .map<WalletModel>((eventJson) => WalletModel.fromJson(eventJson))
            .toList();
      } else {
        walletList.clear();
        balance = '';
        //TotalItems = 0;
        print('am in getLitOfMyCart in else+$response');
        statusRequest = StatusRequest.failure;
      }
    } else {
      walletList.clear();
    }
    update(['CartList']); 
  }

  @override
  void onInit() {
    getListOfWallet();
    super.onInit();
  }
}
