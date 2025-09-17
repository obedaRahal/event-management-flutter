import 'package:event_management/constatn/app_color.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TextFiledSearch extends StatelessWidget {
  const TextFiledSearch({Key? key, required this.changingValue})
      : super(key: key);
  final String? Function(String?) changingValue;
  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: changingValue,
      cursorColor: AppColor.butten,
      style: const TextStyle(
          color: AppColor.bluegrey, fontWeight: FontWeight.bold, fontSize: 18),
      decoration: InputDecoration(
        fillColor: AppColor.mainTextProfile,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: const EdgeInsets.symmetric(vertical: 5, horizontal: 30),
        errorStyle: const TextStyle(fontSize: 12),
        prefixIcon: const Icon(Icons.search_outlined, color: AppColor.bluegrey),
        hintText: 'search'.tr,
        hintStyle: const TextStyle(
            color: AppColor.profileText,
            fontSize: 18,
            fontWeight: FontWeight.bold),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            width: 2,
            color: Colors.orange,
            style: BorderStyle.solid,
          ),

        
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            width: 2,
            color: AppColor.mainTextProfile,
            style: BorderStyle.solid,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            width: 2,
            color: AppColor.mainTextProfile,
            style: BorderStyle.solid,
          ),
        ),
      ),
    );
  }
}
