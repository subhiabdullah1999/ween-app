import 'package:flutter/material.dart';
import 'package:ween/core/constans/appColors.dart';

class CustomReviwes extends StatelessWidget {
  final String textCustom;
  final double widthCustom;
  const CustomReviwes({
    super.key, required this.textCustom, required this.widthCustom,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
         Text(textCustom,style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: AppColors.blackColor2,
                fontSize: 14,
                fontWeight: FontWeight.w500,
                
                
              ),),
              SizedBox(width: 5,),
              Icon(Icons.star,color: AppColors.goldColor,size: 16,),
              SizedBox(width: 5,),
              SizedBox(
                width:widthCustom ,
                child: Divider(color: AppColors.goldColor,thickness: 4,))
    
    
      ],
    );
  }
}