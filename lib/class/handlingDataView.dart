

// ignore_for_file: file_names, camel_case_types

import 'package:event_management/class/statusRequist.dart';
import 'package:flutter/material.dart';

class handlingDataView extends StatelessWidget {
   
  final StatusRequest statusRequest;
  final Widget widget;
  const handlingDataView(
      {Key? key, required this.statusRequest, required this.widget})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
        ?   Center(child: Image.asset("assets/image/googl.jpg" , width: 250 , height: 250))
        : statusRequest == StatusRequest.offlinefailure
            ? Center(child: Image.asset("assets/image/googl.jpg" , width: 250 , height: 250))
            : statusRequest == StatusRequest.serverfailure
                ?Center(child: Image.asset("assets/image/googl.jpg" , width: 250 , height: 250))
                : statusRequest == StatusRequest.failure
                    ? Center(child: Image.asset("assets/image/googl.jpg" , width: 250 , height: 250 ,  ))
                    : widget;
  }
}




class HandlingDataRequest extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;
  const HandlingDataRequest(
      {Key? key, required this.statusRequest, required this.widget})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading
        ? Center(
            child: Image.asset("assets/image/googl.jpg" , width: 250, height: 250))
        : statusRequest == StatusRequest.offlinefailure
            ? Center(
                child:Image.asset("assets/image/googl.jpg" ,
                    width: 250, height: 250))
            : statusRequest == StatusRequest.serverfailure
                ? Center(
                    child: Image.asset("assets/image/googl.jpg" ,
                        width: 250, height: 250))
                : widget;
  }
}