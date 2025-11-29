import 'package:flutter/material.dart';
import 'package:ween/core/constans/appColors.dart';

class SignInWith extends StatelessWidget {
  final void Function()? onTap;
  final String? imagePath;
  final String? textIcon;
  const SignInWith({
    super.key, this.onTap, this.imagePath, this.textIcon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 48,
        width: 327,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(49),
          color: AppColors.whiteColor,
          border: Border.all(color: AppColors.gry2,width: 1)
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(imagePath!,
            width: 24,
            height: 24,
            ),
            SizedBox(width: 10,),
            Text(textIcon!,style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.blackColor2
            ),)
          ],
        ),
      ),
    );
  }
}