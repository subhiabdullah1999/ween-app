import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/core/constans/appColors.dart';

class YouHaveAndNotHaveAccountText extends StatelessWidget {
  final String textHaveAccount;
  final void Function()? onTap;
  final String textINkwell;
  const YouHaveAndNotHaveAccountText({
    super.key, required this.textHaveAccount, this.onTap, required this.textINkwell,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
       Text(textHaveAccount,style: 
       Theme.of(context).textTheme.bodyMedium!.copyWith(
        color: AppColors.blackColor3,
        fontSize: 14,
        fontWeight: FontWeight.w400
    
       )
       ,),
         InkWell(
          onTap:onTap,
          child: Text(textINkwell.tr,style: Theme.of(context).textTheme.titleLarge!.copyWith(color: AppColors.primaryColor,fontSize: 16),))
        
           
      ],
    );
  }
}