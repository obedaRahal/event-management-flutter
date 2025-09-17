// ignore_for_file: unused_import, unused_local_variable, avoid_print

import 'dart:convert';

import 'package:event_management/class/crud.dart';
import 'package:event_management/helper/linkApi.dart';
import 'package:http/http.dart' as http;

class Connectwithgoogledata {
  //Crud crud;
  Connectwithgoogledata(
      //this.crud
      );

  getdata() async {
    final apiService = ApiService();
    final data = await apiService.get(
      //'http://192.168.68.44:8000/api/auth/google'
      'http://127.0.0.1:8000/api/auth/google'
      );
    print('getdataaaa');
    //var response = await crud.getMethod(
    //  AppLink.connectWithGoogle );
    //return response.fold((l) => l, (r) => r);
  }
}

class ApiService {
  Future<dynamic> get(String url) async {
    try {
      final response = await http.get(Uri.parse(url));
      // Check statuss
      if (response.statusCode == 200) {
        print('connectwith goog data${response.statusCode}');
        // If the status code is 200 (OK), parse the response body as JSON
        return jsonDecode(response.body);
      } else {
        print(
            'Failed to fetch data. Status code: ${response.statusCode}, Response: ${response.body}');
        throw Exception(
            'Failed to fetch data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error during GET request: $e');
      return null;
    }
  }
}
