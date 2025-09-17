// // ignore_for_file: file_names, unnecessary_import, camel_case_types, avoid_print

// import 'package:event_management/class/handlingData.dart';
// import 'package:event_management/class/statusRequist.dart';
// import 'package:event_management/services/service.dart';
// import 'package:event_management/services/authData/connectWithGoogleData.dart.dart';
// import 'package:get/get.dart';
// import 'package:get/get_state_manager/src/simple/get_controllers.dart';

// abstract class googleController extends GetxController {
//   connectWithGoogleMethod();
// }

// class GoogleControllerImp extends googleController {
//   MyServices myServices = Get.find();
//   late StatusRequest statusRequest = StatusRequest.none;
//   Connectwithgoogledata connectWithGoogle = Connectwithgoogledata();
//   @override
//   connectWithGoogleMethod() async {
//     statusRequest = StatusRequest.loading;
//     update();
//     var response = await connectWithGoogle.getdata();
//     print("==========google============ Controller $response ");
//     statusRequest = handlingData(response);
//     if (StatusRequest.success == statusRequest) {
//       print('im inGoogleControllerImp in if (StatusRequest.success == statusRequest)');
      
//     }
//     update();
//   }
// }
