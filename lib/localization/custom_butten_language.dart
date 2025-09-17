//import 'package:ecommerce_manegmeant_system/core/constatn/app_color.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:flutter/material.dart';

class CustomButtenLanguage extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  const CustomButtenLanguage({Key? key, required this.text, this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: ElevatedButton(
        onPressed: onPressed,
        style: const ButtonStyle(
          backgroundColor: MaterialStatePropertyAll(AppColor.chosenButten),
        ),
        child: Text(
          text,
          style: const TextStyle(
              fontWeight: FontWeight.bold, fontSize: 20, color: AppColor.white),
        ),
      ),
    );
  }
}
