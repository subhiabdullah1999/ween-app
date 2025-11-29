import 'package:flutter/material.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';

class AlertDone extends StatelessWidget {
  const AlertDone({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      content: Container(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 12),
        width: 320,
        height:270,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(15),
          
        ),
        child: Column(
          children: [
            SizedBox(
                  width: 154,
              height: 107,
              child: Image.asset("assets/images/done1.png",
                  
              ),
            ),
            CustomZisedBoxHeight(heightCustom: 25),
            Text("Thanks for signing up!",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.primaryColor,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          
                          
                        ),),
                        CustomZisedBoxHeight(heightCustom: 10),
                         Text("We’ll review your request within 48\n hoursnand let you know once it’s approved.",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.blackColors9,
                          fontSize: 14,
                          fontWeight: FontWeight.w400
                          
                        ),
                        textAlign: TextAlign.center,
                        ),
          ],
        ),
      ),
    );
  }
}