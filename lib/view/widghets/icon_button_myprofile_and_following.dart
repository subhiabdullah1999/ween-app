import 'package:flutter/material.dart';

class IconButtonMyProfileAndFollwing extends StatelessWidget {
  final void Function()? onTap;
  final Color iconcolor;
  final Color textcolor;
  final String textIcon;

  const IconButtonMyProfileAndFollwing({
    super.key, this.onTap, required this.iconcolor, required this.textcolor, required this.textIcon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:onTap,
      child: Container(
        width: 152,
        height: 42,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: iconcolor
        ),
        child: Center(
          child:Text(textIcon,style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: textcolor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          
                          
                        ),) ,
        ),
      ),
    );
  }
}