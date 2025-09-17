//import 'package:ecommerce_manegmeant_system/core/constatn/app_color.dart';
import 'package:event_management/constatn/app_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CostemLogin extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  const CostemLogin({Key? key, required this.text, required this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: const ButtonStyle(
        backgroundColor: MaterialStatePropertyAll(AppColor.chosenButten),
      ),
      child: Text(
        text,
        style: const TextStyle(
            color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }
}
