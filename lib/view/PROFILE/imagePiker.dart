
import 'dart:io';

import 'package:event_management/class/handlingData.dart';
import 'package:event_management/class/statusRequist.dart';
import 'package:event_management/services/PROFILEDATA/profile_image_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:image_picker/image_picker.dart';

abstract class ImagePickers extends GetxController {
  imagePickers(ImageSource imageSource);
}

class ImagePickersImp extends ImagePickers {
  late File image;
  var selectedImagePath = ''.obs;
  ProfileImageData profileImageData = ProfileImageData(Get.find());
  late StatusRequest statusRequest;
  @override
  imagePickers(imageSource) async {
    var pickedFile = await ImagePicker().pickImage(source: imageSource);
    if (pickedFile != null) {
      // pickedFile = image as XFile?;
      selectedImagePath.value = pickedFile.path;
      postImageDataController(selectedImagePath.value);
    } else {
      Get.snackbar('!?', 'no image selected',
          backgroundColor: Colors.red,
          icon: const Icon(Icons.error_outline_outlined),
          colorText: Colors.white);
    }
  }

  postImageDataController(selectedImagePath) async {
    statusRequest = StatusRequest.loading;
    var response = await profileImageData.postImageData(selectedImagePath);
    statusRequest = handlingData(response);
    if (StatusRequest.success == statusRequest) {
      //////////////////////////////**********//////////////////////////////////
      if (response["status_code"] == 200 || response['status_code'] == 201) {
        Get.snackbar('!!', '${response['message']}',
            backgroundColor: Colors.red,
            icon: const Icon(Icons.delete_forever),
            colorText: Colors.white);
      } else {
        statusRequest == StatusRequest.failure;
      }
    }
    update();
  }
}

// import 'dart:convert';
// import 'dart:io';
// import 'package:event_management/class/handlingData.dart';
// import 'package:event_management/class/statusRequist.dart';
// import 'package:event_management/services/PROFILEDATA/profile_image_data.dart';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:path/path.dart'; // For file name extraction
// import 'package:mime/mime.dart'; // For MIME type detection
// import 'package:get/get.dart';
// import 'package:image_picker/image_picker.dart';

// abstract class ImagePickers extends GetxController {
//   imagePickers(ImageSource imageSource);
// }

// class ImagePickersImp extends ImagePickers {
//   late File image;
//   var selectedImagePath = ''.obs;

//   @override
//   imagePickers(ImageSource imageSource) async {
//     var pickedFile = await ImagePicker().pickImage(source: imageSource);
//     if (pickedFile != null) {
//       selectedImagePath.value = pickedFile.path;
//       // Now, call the method to upload the image
//       postImageDataController(selectedImagePath.value);
//     } else {
//       Get.snackbar('Error', 'No image selected',
//           backgroundColor: Colors.red,
//           icon: const Icon(Icons.error_outline_outlined),
//           colorText: Colors.white);
//     }
//   }

//   late StatusRequest statusRequest;

//   ProfileImageData profileImageData = ProfileImageData('');
// // In ImagePickersImp
//   postImageDataController(String selectedImagePath) async {
//     statusRequest = StatusRequest.loading;
//     var response = await profileImageData.postImageData(selectedImagePath);
//     statusRequest = handlingData(
//         response); // Assuming this is a method you already have for handling responses
//     if (StatusRequest.success == statusRequest) {
//       if (response["status_code"] == 200 || response['status_code'] == 201) {
//         Get.snackbar('Success', '${response['message']}',
//             backgroundColor: Colors.green,
//             icon: const Icon(Icons.check_circle),
//             colorText: Colors.white);
//       } else {
//         Get.snackbar('Error', 'Failed to upload image',
//             backgroundColor: Colors.red,
//             icon: const Icon(Icons.error),
//             colorText: Colors.white);
//       }
//     } else {
//       Get.snackbar('Error', 'An error occurred',
//           backgroundColor: Colors.red,
//           icon: const Icon(Icons.error),
//           colorText: Colors.white);
//     }
//     update();
//   }
// }
