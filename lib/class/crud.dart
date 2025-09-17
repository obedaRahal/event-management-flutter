// ignore_for_file: unused_import, avoid_print, prefer_const_constructors, non_constant_identifier_names, unnecessary_brace_in_string_interps

import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:event_management/class/checkInternwt.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:event_management/class/statusRequist.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Crud {
///////////////////this one for log in reg and forgot passsssssssss
  Future<Either<StatusRequest, Map>> postData(String linkurl, Map data) async {
    try {
      // if (await checkInternet()) {
      var response = await http.post(Uri.parse(linkurl), body: data);
      debugPrint('im in crud ${response.statusCode}');

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 405) {
        print(' im in crud class  ${response.statusCode}');
        print(' im in crud class  ${response.body}');
        dynamic responsebody = jsonDecode(response.body);
        print('im in crud classs after responsebody $responsebody');

        return Right(responsebody);
      } else {
        print('immmmmmmm in crud in serverfailure ----------------');
        return const Left(StatusRequest.serverfailure);
      }
      // } else {
      //   return const Left(StatusRequest.offlinefailure);
      // }
    } catch (_) {
      return const Left(StatusRequest.serverfailure);
    }
  }

///////////////////////////////////////////////////////////
  /////post and get list of map (location detail)
  Future<Either<StatusRequest, dynamic>> postDataAndGetListMap(
      String linkurl, Map data) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
      };

      // if (await checkInternet()) {
      // Convert all values in the data map to strings
      Map<String, String> stringData =
          data.map((key, value) => MapEntry(key.toString(), value.toString()));
      var response = await http.post(Uri.parse(linkurl),
          headers: headers, body: stringData);
      debugPrint('im in crud ${response.statusCode}');

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 404 ||
          response.statusCode == 403 ||
          response.statusCode == 400 ||
          response.statusCode == 405 ||
          response.statusCode == 422 ||
          response.statusCode == 409) {
        print(' im in crud class  ${response.statusCode}');
        print(' im in crud class  ${response.body}');
        dynamic responsebody = jsonDecode(response.body);
        print('im in crud classs after responsebody $responsebody');

        return Right(responsebody);
      } else {
        print('immmmmmmm in crud in serverfailure ----------------');
        return const Left(StatusRequest.serverfailure);
      }
      // } else {
      //   return const Left(StatusRequest.offlinefailure);
      // }
    } catch (_) {
      return const Left(StatusRequest.serverfailure);
    }
  }

  /////post and get map GetMapByIdUrl(location detail)
  Future<Either<StatusRequest, dynamic>> postDataAndGetMapByIdUrl(
      String linkurl, int Id, String FoDrAc) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
      };

      // if (await checkInternet()) {
      // Convert all values in the data map to strings
      // Map<String, String> stringData =
      //     data.map((key, value) => MapEntry(key.toString(), value.toString()));
      var response = await http.post(
        Uri.parse('$linkurl/$Id/$FoDrAc'),
        headers: headers,
      );
      debugPrint('im in crud ${response.statusCode}');

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 202 ||
          response.statusCode == 400 ||
          response.statusCode == 422 ||
          response.statusCode == 404 ||
          response.statusCode == 405 ||
          response.statusCode == 409) {
        print(' im in crud class  ${response.statusCode}');
        print(' im in crud class  ${response.body}');
        dynamic responsebody = jsonDecode(response.body);
        print('im in crud classs after responsebody $responsebody');

        return Right(responsebody);
      } else {
        print('immmmmmmm in crud in serverfailure ----------------');
        return const Left(StatusRequest.serverfailure);
      }
      // } else {
      //   return const Left(StatusRequest.offlinefailure);
      // }
    } catch (_) {
      return const Left(StatusRequest.serverfailure);
    }
  }

  //to get a one map
  Future<Either<StatusRequest, Map>> getMethod(
    String linkurl,
  ) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    Map<String, String> headers = {
      'Authorization': 'Bearer $token',
    };

    print('gettttttttttt');
    try {
      // if (await checkInternet()) {
      var response = await http.get(Uri.parse(linkurl), headers: headers);
      print('im in crud gettdata ${response.statusCode}');
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 405) {
        print(' im in crud class get ${response.statusCode}');
        print(' im in crud class  ${response.body}');

        Map responsebody = jsonDecode(response.body);
        print('responsebody in crud in get $responsebody');
        print('im in crud classs after responsebody $responsebody');

        return Right(responsebody);
      } else {
        print('immmmmmmm in crud in serverfailure ----------------');
        return const Left(StatusRequest.serverfailure);
      }
      // } else {
      //   return const Left(StatusRequest.offlinefailure);
      // }
    } catch (_) {
      return const Left(StatusRequest.serverfailure);
    }
  }

  //to get a one map with id in urllllllllllll
  Future<Either<StatusRequest, Map>> getMethodById(
      String linkurl, int id) async {
    print('gettttttttttt');
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
      };
      // if (await checkInternet()) {
      var response =
          await http.get(Uri.parse('$linkurl/$id'), headers: headers);
      print('im in crud gettdata ${response.statusCode}');

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 404 ||
          response.statusCode == 405) {
        print(' im in crud class get ${response.statusCode}');
        print(' im in crud class  ${response.body}');

        Map responsebody = jsonDecode(response.body);
        print('responsebody in crud in get $responsebody');
        print('im in crud classs after responsebody $responsebody');

        return Right(responsebody);
      } else {
        print('immmmmmmm in crud in serverfailure ----------------');
        return const Left(StatusRequest.serverfailure);
      }
      // } else {
      //   return const Left(StatusRequest.offlinefailure);
      // }
    } catch (_) {
      return const Left(StatusRequest.serverfailure);
    }
  }


///////////////////////////// foooooooor mmobile pdf
  Future<Either<StatusRequest, Map<String, dynamic>>> getMethodByIdFORPDF(
    String linkUrl, int id) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    Map<String, String> headers = {
      if (token != null) 'Authorization': 'Bearer $token',
    };

    var response = await http.get(Uri.parse('$linkUrl/$id'), headers: headers);

    print('HTTP Status Code: ${response.statusCode}');
    print('Response Headers: ${response.headers}');
    print('Response Body: ${response.body}');

    final contentType = response.headers['content-type'];
    if (contentType != null && contentType.contains('application/json')) {
      try {
        Map<String, dynamic> responseBody = jsonDecode(response.body);
        print('Parsed Response Body: $responseBody');
        return Right(responseBody);
      } catch (e) {
        print('JSON Decode Error: $e');
        return const Left(StatusRequest.serverfailure);
      }
    } else if (contentType != null && contentType.contains('application/pdf')) {
      print('Received PDF file');

      await requestStoragePermission();

      try {
        final pdfBytes = response.bodyBytes;

        final directory = Directory('/storage/emulated/0/Download');
        
        if (!await directory.exists()) {
          await directory.create(recursive: true);
        }

        final timestamp = DateTime.now().millisecondsSinceEpoch;
        final filePath = '${directory.path}/receipt_$id$timestamp.pdf';
        final file = File(filePath);

        await file.writeAsBytes(pdfBytes);
        
        print('PDF saved to $filePath');

        Get.snackbar(
          'Success',
          'PDF saved to: $filePath',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        );

        return const Left(StatusRequest.pdfReceived); 
      } catch (e) {
        print('Error saving PDF: $e');
        return const Left(StatusRequest.serverfailure);
      }
    } else {
      print('Unexpected Content-Type: $contentType');
      return const Left(StatusRequest.serverfailure);
    }
  } catch (e) {
    print('Exception: $e');
    return const Left(StatusRequest.serverfailure);
  }
}

Future<void> requestStoragePermission() async {
  if (await Permission.storage.request().isGranted) {
  } else {
    Get.snackbar(
      'Permission Denied',
      'Storage permission is required to save PDF files.',
      backgroundColor: Colors.red,
      colorText: Colors.white,
      snackPosition: SnackPosition.TOP,
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
    );
  }
}


  Future<Either<StatusRequest, dynamic>> getMethodByIdAndComplementOfURL(
      String linkurl, int id, String complementOfURL) async {
    print('gettttttttttt');
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
      };
      // if (await checkInternet()) {
      var response = await http.get(Uri.parse('$linkurl/$id/$complementOfURL'),
          headers: headers);
      print('im in crud gettdata ${response.statusCode}');

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 404 ||
          response.statusCode == 405) {
        print(' im in crud class get ${response.statusCode}');
        print(' im in crud class  ${response.body}');

        dynamic responsebody = jsonDecode(response.body);
        print('responsebody in crud in get $responsebody');
        print('im in crud classs after responsebody $responsebody');

        return Right(responsebody);
      } else {
        print('immmmmmmm in crud in serverfailure ----------------');
        return const Left(StatusRequest.serverfailure);
      }
      // } else {
      //   return const Left(StatusRequest.offlinefailure);
      // }
    } catch (_) {
      return const Left(StatusRequest.serverfailure);
    }
  }

  Future<Either<StatusRequest, Map<String, dynamic>>> deleteMethodById(
      String linkurl, int id) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
      };

      var response = await http.delete(
        Uri.parse('$linkurl/$id'),
        headers: headers,
      );

      print('Delete request status code: ${response.statusCode}');

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 400 ||
          response.statusCode == 403) {
        Map<String, dynamic> responseBody = jsonDecode(response.body);
        print('Delete request response body: $responseBody');
        return Right(responseBody);
      } else {
        print('Failed to delete item');
        return Left(StatusRequest.serverfailure);
      }
    } catch (e) {
      print('Exception during delete request: $e');
      return Left(StatusRequest.serverfailure);
    }
  }

///////////delete method by id like delete user feedback
  Future<Either<StatusRequest, Map<String, dynamic>>> deleteMethod(
      String linkurl) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
      };

      var response = await http.delete(
        Uri.parse(linkurl),
        headers: headers,
      );

      print('Delete request status code: ${response.statusCode}');
      print('Delete request status code: ${response}');

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 404) {
        Map<String, dynamic> responseBody = jsonDecode(response.body);
        print('Delete request response body: $responseBody');
        return Right(responseBody);
      } else {
        print('Failed to delete item');
        return Left(StatusRequest.serverfailure);
      }
    } catch (e) {
      print('Exception during delete request: $e');
      return Left(StatusRequest.serverfailure);
    }
  }

  //to get a list of maps
  Future<Either<StatusRequest, dynamic>> getListOfMapMethod(
      String linkUrl) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
      };

      var response = await http.get(Uri.parse(linkUrl), headers: headers);

      print(response.statusCode);
      // Check the status code
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 404 ||
          response.statusCode == 422 ||
          response.statusCode == 405) {
        // Decode the response body
        dynamic responseBody = jsonDecode(response.body);

        return Right(responseBody);
      } else {
        return Left(StatusRequest.serverfailure);
      }
    } catch (_) {
      return Left(StatusRequest.serverfailure);
    }
  }

  //to get a list of maps and take an ID in URL
  Future<Either<StatusRequest, dynamic>> getListOfMapMethodById(
    String linkUrl,
    int Id,
  ) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
      };
      var response =
          await http.get(Uri.parse('$linkUrl/$Id'), headers: headers);

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 405) {
        dynamic responseBody = jsonDecode(response.body);

        return Right(responseBody);
      } else {
        return Left(StatusRequest.serverfailure);
      }
    } catch (_) {
      return Left(StatusRequest.serverfailure);
    }
  }

  //to get a list of maps and take 2 IDs in URL
  Future<Either<StatusRequest, dynamic>> getListOfMapMethodByTowId(
    String linkUrl,
    int Id1,
    int Id2,
  ) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
      };
      var response =
          await http.get(Uri.parse('$linkUrl/$Id1/$Id2'), headers: headers);

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 404 ||
          response.statusCode == 422 ||
          response.statusCode == 405) {
        dynamic responseBody = jsonDecode(response.body);

        return Right(responseBody);
      } else {
        print(response);
        return Left(StatusRequest.serverfailure);
      }
    } catch (e) {
      print('Exception: $e');
      return Left(StatusRequest.serverfailure);
    }
  }

  // Method to get a list of strings like governorateeeeeeeeee
  Future<Either<StatusRequest, List<String>>> getListOfStrings(
      String linkUrl) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
      };
      var response = await http.get(Uri.parse(linkUrl), headers: headers);
      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 405) {
        List<String> responseBody =
            List<String>.from(jsonDecode(response.body));
        return Right(responseBody);
      } else {
        return Left(StatusRequest.serverfailure);
      }
    } catch (_) {
      return Left(StatusRequest.serverfailure);
    }
  }

  Future<Either<StatusRequest, Map>> postDataWithToken(
      String linkurl, Map data) async {
    try {
      // if (await checkInternet()) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");

      Map<String, String> headers = {
        'Authorization': 'Bearer $token',
      };
      print(token);
      print('iam in crude postDataWithToken');
      var response =
          await http.post(Uri.parse(linkurl), body: data, headers: headers);
      debugPrint('im in crud ${response.statusCode}');

      if (response.statusCode == 200 ||
          response.statusCode == 201 ||
          response.statusCode == 422 ||
          response.statusCode == 422 ||
          response.statusCode == 404 ||
          response.statusCode == 400 ||
          response.statusCode == 405) {
        print(' im in crud class  ${response.statusCode}');
        print(' im in crud class  ${response.body}');
        dynamic responsebody = jsonDecode(response.body);
        print('im in crud classs after responsebody $responsebody');

        return Right(responsebody);
      } else {
        print('immmmmmmm in crud in serverfailure ----------------');
        return const Left(StatusRequest.serverfailure);
      }
      // } else {
      //   return const Left(StatusRequest.offlinefailure);
      // }
    } catch (_) {
      return const Left(StatusRequest.serverfailure);
    }
  }
}
