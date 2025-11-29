import 'package:flutter/material.dart';
import 'package:ween/core/constans/appColors.dart';

class IconChatAndNotification extends StatelessWidget {
  final void Function()? onTap;
  final IconData iconData;
  const IconChatAndNotification({
    super.key, this.onTap, required this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          border: Border.all(color: AppColors.gry7,width: 1),
          shape: BoxShape.circle,
        ),
        child: Icon(iconData,color: AppColors.blackColor2,size: 20,),
      ),
    );
  }
}