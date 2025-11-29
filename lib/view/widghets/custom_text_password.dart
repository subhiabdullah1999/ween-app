import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/core/constans/appColors.dart';

class CustomTextPasswordLoginScreen extends StatelessWidget {
  final String customText;
  const CustomTextPasswordLoginScreen({
    super.key, required this.customText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        children: [
          Text(customText.tr,style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            fontSize: 12,
            height: 1.2
          ),textAlign: TextAlign.start,),
          Icon(Icons.star,color: AppColors.redcolor2,size: 6,)
        ],
      ),
    );
  }
}