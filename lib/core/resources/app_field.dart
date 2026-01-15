import 'package:flutter/material.dart';
import 'app_color.dart';

class AppField extends StatelessWidget {
  const AppField({
    super.key,
    required this.hintText,
    this.obscureText = false,
    this.endIcon, this.controller,
  });

  final String hintText;
  final bool obscureText;
  final Widget? endIcon;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.transparent,
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0xffE6E6E6)),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: AppColor.secondary,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey),
        suffixIcon: endIcon,
      ),
      style: const TextStyle(color: Colors.black),
      cursorColor: AppColor.secondary,
    );
  }
}
