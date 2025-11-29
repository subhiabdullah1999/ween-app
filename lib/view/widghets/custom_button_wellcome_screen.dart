import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/core/constans/appColors.dart';

class CustomIconButtonWellcomeScreen extends StatelessWidget {
 final void Function()? onTap;
 final Color customColor;
 final String customTextButton;
  const CustomIconButtonWellcomeScreen({
    super.key,
    this.onTap, required this.customColor, required this.customTextButton
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 48,
        width: 327,
        decoration: BoxDecoration(color:customColor,borderRadius: BorderRadius.circular(50), ),
        child: Center(child: Text(customTextButton.tr,style: Theme.of(context).textTheme.bodyMedium!.copyWith(
          color: AppColors.whiteColor,
          fontSize: 15,
          fontWeight: FontWeight.w700
        ),),),
      ),
    );
  }
}