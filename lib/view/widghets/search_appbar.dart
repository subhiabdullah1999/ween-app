import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ween/core/constans/appColors.dart';

class SearchAppbar extends StatelessWidget {
  final bool onlyRead;
  final double width;
  final double height;
  final void Function()? onTap;

  const SearchAppbar({
    super.key, 
    required this.onlyRead, 
    this.onTap, 
    required this.width, 
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(15.0),
        boxShadow: [
          BoxShadow(
            blurRadius: 30,
            offset: Offset(0, 0),
            spreadRadius: 0,
            color: AppColors.gry9.withOpacity(0.08)
          )
        ]
      ),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height:45,
              child: TextField(
                onTap: onTap,
                readOnly: onlyRead,
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.only(bottom: 17),
                  hintText: 'Where do you want to go today?',
                  hintStyle: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(
                          color: AppColors.blackColor2.withOpacity(0.6), 
                          fontSize: 12,
                          fontWeight: FontWeight.w400),
                  border: InputBorder.none,
                  icon: Icon(Icons.search_sharp,
                      color: AppColors.blackColors7, size: 22),
                ),
              ),
            ),
          ),
          Container(
            width: 2,
            height: 25,
            color: AppColors.blackColor2.withOpacity(0.8),
          ),
          SizedBox(width: 10),
          InkWell(
            onTap: (){},
            child: SvgPicture.asset("assets/icons/ttt.svg",
              color: AppColors.primaryColor,
            ),
          )
        ],
      ),
    );
  }
}