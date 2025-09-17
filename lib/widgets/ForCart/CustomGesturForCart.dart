// ignore_for_file: prefer_const_constructors, use_key_in_widget_constructors, file_names, prefer_const_constructors_in_immutables

import 'package:flutter/material.dart';
import 'package:event_management/constatn/app_color.dart';

class CustomGesturForCart extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;
  final double paddingHorizonal;

  CustomGesturForCart({
    required this.text,
    required this.isSelected,
    required this.onTap,
    this.paddingHorizonal=15
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: 6,
          horizontal: paddingHorizonal,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.b : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(
            color: isSelected ? Colors.transparent : AppColor.b,
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontFamily: 'Poppins-Light',
            color: isSelected ? Colors.white : AppColor.b,
          ),
        ),
      ),
    );
  }
}
