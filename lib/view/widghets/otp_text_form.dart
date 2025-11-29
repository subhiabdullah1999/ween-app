
import 'package:flutter/material.dart';

import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:ween/core/constans/appColors.dart';


class OtpTextForm extends StatelessWidget {
  final void Function(String)? onSubmit;

  const OtpTextForm({
    super.key,
    this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 2,right: 100),
      child: PinCodeTextField(
        animationCurve: Curves.bounceInOut,
        scrollPadding: EdgeInsets.symmetric(horizontal: 2),
        autoFocus: true,
        onSubmitted: onSubmit,

        appContext: context,
        length: 4, // عدد الخانات المطلوبة
        obscureText: false,
        animationType: AnimationType.fade,
        pinTheme: PinTheme(
          
          shape: PinCodeFieldShape.box,
          borderRadius: BorderRadius.circular(8),
          fieldHeight: 50,
          fieldWidth: 50,
          activeFillColor: AppColors.gry2,
          activeColor: AppColors.primaryColor,
          inactiveColor: AppColors.oraColor,
          selectedColor: AppColors.primColor,
        ),
        animationDuration: Duration(milliseconds: 300),
        backgroundColor: Colors.transparent,
        enableActiveFill: false,
        keyboardType: TextInputType.number,
        onCompleted: onSubmit, onChanged: (String value) {  },
      ),
    );
  }
}