import 'package:event_management/constatn/app_color.dart';
import 'package:flutter/material.dart';

//import '../../../core/constatn/app_color.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    Key? key,
    required this.textForm,
    required this.icon,
    required this.hint,
    required this.keyboardType,
    required this.invisible,
    required this.myController,
    required this.valid,
    // required this.valid,
  }) : super(key: key);

  final String textForm;
  final IconData icon;
  final String hint;
  final TextInputType keyboardType;
  final bool invisible;
  final TextEditingController myController;
  final String? Function(String?) valid;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextFormField(
        //cursorHeight: 10,
        validator: valid,
        controller: myController,
        obscureText: invisible,
        keyboardType: keyboardType,
        cursorColor: AppColor.butten,
        style: const TextStyle(color: AppColor.bluegrey),
        decoration: InputDecoration(
          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding: EdgeInsets.symmetric(vertical: 17, horizontal: 20),
          errorStyle: const TextStyle(fontSize: 12),
          // fillColor: AppColor.black,
          suffixIcon: Icon(icon, color: AppColor.bluegrey),
          label: Text(textForm),
          labelStyle: const TextStyle(
            color: AppColor.chosenText,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          hintText: hint,
          hintStyle: const TextStyle(color: AppColor.hintLTextForm),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              width: 2,
              color: AppColor.borderTextForm,
              style: BorderStyle.solid,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              //width: 2,
              color: Colors.red,
              //style: BorderStyle.solid,
            ),
          ),

          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              width: 1,
              color: AppColor.borderTextForm,
              style: BorderStyle.solid,
            ),
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              width: 1,
              color: AppColor.borderTextForm,
              style: BorderStyle.solid,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(
              width: 1,
              color: AppColor.borderTextForm,
              style: BorderStyle.solid,
            ),
          ),
        ),
      ),
    );
  }
}
