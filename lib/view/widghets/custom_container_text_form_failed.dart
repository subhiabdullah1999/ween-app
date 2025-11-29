import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/core/constans/appColors.dart';


class CustomContainetTextFormFailed extends StatelessWidget {
  TextInputType? keyboardType;
  String? hintText;
  Widget? suffix;
  bool? obscureText;
  int? maxLines;
  
  CustomContainetTextFormFailed({
    super.key,
    this.keyboardType,
    this.hintText,
    this.suffix,
    this.obscureText,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    // تأكد من أن obscureText يكون false إذا كان maxLines > 1
    final isObscure = obscureText ?? false;
    final effectiveMaxLines = maxLines ?? 1;
    final effectiveObscureText = effectiveMaxLines > 1 ? false : isObscure;

    return TextFormField(
      maxLines: effectiveMaxLines,
      style: TextStyle(color: AppColors.blackColor),
      cursorHeight: 20,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        fillColor: AppColors.gry3.withOpacity(0.2),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColors.gry2, width: 1),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
        hintText: hintText!.tr,
        hintStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        suffix: suffix,
      ),
      obscureText: effectiveObscureText,
    );
  }
}