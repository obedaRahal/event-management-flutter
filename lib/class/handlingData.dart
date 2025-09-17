// ignore_for_file: unused_import, file_names

import 'package:event_management/class/statusRequist.dart';
import 'package:flutter/widgets.dart';

handlingData(response) {
  //
  if (response is StatusRequest) {
    return response;
  } else {
    return StatusRequest.success;
  }
}
