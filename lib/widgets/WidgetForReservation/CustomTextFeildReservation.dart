// ignore_for_file: prefer_const_constructors, file_names

import 'package:flutter/material.dart';

class CustomTextFieldReservation extends StatelessWidget {
  final String hintText;
  final IconData icon;
  final double iconSize;
  final Color iconColor;
  final double dividerHeight;
  final Color dividerColor;
  final String? Function(String?)? validator;
  final TextEditingController myController;
  final TextInputType inputType;

  const CustomTextFieldReservation({
    Key? key,
    required this.hintText,
    required this.icon,
    required this.myController,
    this.iconSize = 24.0,
    this.iconColor = Colors.grey,
    this.dividerHeight = 34.0,
    this.dividerColor = Colors.grey,
    this.validator,
    this.inputType = TextInputType.text, // default to text input
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      //height: 44,
      //width: 490,
      child: TextFormField(
        keyboardType: inputType,
        controller: myController,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
          prefixIcon: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0), // Adjust padding here
            child: Container(
              //height: 10,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10), // Adjust padding for the icon
                    child: Icon(icon, color: iconColor, size: 22),
                  ),
                  Container(
                    height: dividerHeight, // Adjust height of the divider
                    width: 1, // Adjust width of the divider
                    color: dividerColor, // Divider color
                  ),
                  SizedBox(width: 6),
                ],
              ),
            ),
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 0.0), // Adjust vertical and horizontal padding
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(0)),
            borderSide: BorderSide(color: Colors.grey),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(0.0)),
            borderSide: BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(0.0)),
            borderSide: BorderSide(color: Colors.grey),
          ),
        ),
        validator: validator,
      ),
    );
  }
}
