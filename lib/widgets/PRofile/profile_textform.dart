
import 'package:event_management/constatn/app_color.dart';
import 'package:event_management/constatn/app_images.dart';
import 'package:flutter/material.dart';

class ProfileTextFormFile extends StatelessWidget {
  final String label;
  final String hintText;
  final double width;
  final TextInputType textTyp;
  final TextEditingController myController;
  const ProfileTextFormFile(
      {Key? key,
      required this.label,
      required this.hintText,
      required this.width,
      required this.myController,
      required this.textTyp})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          SizedBox(
            height: 40,
            width: width,
            child: TextFormField(
              // validator: valid,
              controller: myController,
              // obscureText: invisible,
              keyboardType: textTyp,
              cursorColor: AppColor.butten,
              style: const TextStyle(color: AppColor.bluegrey),
              decoration: InputDecoration(
                fillColor: AppColor.mainTextProfile,
                floatingLabelBehavior: FloatingLabelBehavior.always,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 5, horizontal: 30),
                errorStyle: const TextStyle(fontSize: 12),
                // fillColor: AppColor.black,
                // suffixIcon: Icon(icon, color: AppColor.bluegrey),
                label: Text(label),
                labelStyle: const TextStyle(
                  color: AppColor.mainTextProfile,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                hintText: hintText,
                hintStyle: const TextStyle(
                    color: AppColor.profileText,
                    fontSize: 12,
                    fontWeight: FontWeight.bold),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(
                    width: 10,
                    color: AppColor.borderTextForm,
                    style: BorderStyle.solid,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(
                    width: 2,
                    color: AppColor.butten,
                    style: BorderStyle.solid,
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 25),
            child: SizedBox(
                width: 20, height: 30, child: Image.asset(AppImage.pen)),
          ),
        ],
      ),
    );
  }
}
