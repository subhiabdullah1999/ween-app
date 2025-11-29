import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:ween/controller/alert_ratting_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_button_wellcome_screen.dart';
import 'package:ween/view/widghets/custom_container_text_form_failed.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';

class CustomAlertReatting extends StatelessWidget {
  const CustomAlertReatting({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
 
     Get.put(AlertRattingControllerImp());
    
    return GetBuilder<AlertRattingControllerImp>(builder: (controller)=>
    AlertDialog(
      contentPadding: EdgeInsets.zero,
      backgroundColor: Colors.transparent,
      content: Container(
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 12),
        width: 320,
        height:450,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(18),
          
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(onPressed: (){
                  Get.back();
                }, icon: SvgPicture.asset("assets/icons/iconX.svg")),
                Text("Rating",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: AppColors.blackColors13,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            
                            
                          ),),
                          SizedBox(width: 30,)
              ],
            ),
            CustomZisedBoxHeight(heightCustom: 10),
            
            Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   for(int i=0; i<5; i++)
                    InkWell(
                      onTap: (){
                         controller.isSelsctedRate(i);
                         controller.currentRating=controller.starStates.where((state) => state).length;
                        controller.update();
                      },
                      child: controller.starStates[i]?SvgPicture.asset("assets/icons/star.svg"):
                      SvgPicture.asset("assets/icons/starr.svg")
                      ),
                    SizedBox(width: 4,),
                ],
              ),

              CustomZisedBoxHeight(heightCustom: 25),
               CustomContainetTextFormFailed(keyboardType: TextInputType.text,hintText: "Write your review here ...",
                    maxLines: 10,
                   
                                     ),
              CustomZisedBoxHeight(heightCustom: 10),
              CustomIconButtonWellcomeScreen(onTap: (){
             
              },
              customTextButton: "Submit",customColor: AppColors.primaryColor,),


           
          ],
        ),
      ),
    )
    );
  }
}