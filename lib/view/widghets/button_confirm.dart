import 'package:flutter/material.dart';
import 'package:ween/view/widghets/icon_button_tracking.dart';

class InkwellIconButtonTraking extends StatelessWidget {
  final String titleText;
   final void Function() onTap;
   final Color colorIcon;
  const InkwellIconButtonTraking({
    super.key, required this.titleText,required this.onTap, required this.colorIcon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child:
      IconButtonTarcking(textTile: titleText,colorIcon:colorIcon 
      ,)
    );
  }
}