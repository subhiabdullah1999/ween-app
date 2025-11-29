import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:ween/controller/reset_password_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_button_wellcome_screen.dart';
import 'package:ween/view/widghets/custom_container_text_form_failed.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';
import 'package:ween/view/widghets/custom_text_password.dart';
import 'package:ween/view/widghets/text_sign_up.dart';
import 'package:ween/view/widghets/you_have_and_not_have_account.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ResetPasswordControllerImp());
     double width = MediaQuery.of(context).size.width;
    return  Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
      leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back,
      size: 24,
      color: AppColors.blackColor2,
      )),
      
      ),
      body: GetBuilder<ResetPasswordControllerImp>(builder: (controller)=>
      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
           TextSignUp(textSignUp: "Let’s reset your password.",),
            CustomZisedBoxHeight(heightCustom: 10),
                   Text( "We will email you a link you can use to reset your",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.gry4,
                    fontSize: 14,
                    fontWeight: FontWeight.w400
                   ),),
                   Text( "ayomideusman606@yahoo.com",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.blackColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w400
                   ),),
          
           CustomZisedBoxHeight(heightCustom: 30),
             Form(
               child: Container(
                width: width,
                // margin: EdgeInsets.symmetric(horizontal: 38),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  

                  
                    
                 CustomTextPasswordLoginScreen(customText: "Email Address",),
                     CustomContainetTextFormFailed(keyboardType: TextInputType.emailAddress,hintText: "ayomideusman606@yahoo.com",
                   
                  ),
              
                  
                   
                    
                    CustomZisedBoxHeight(heightCustom: 18),
                   
                      
            CustomIconButtonWellcomeScreen(onTap: (){
             
              },
              customTextButton: "Next",customColor: AppColors.primaryColor,),
                      
             
             
             
              CustomZisedBoxHeight(heightCustom: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                              onTap:(){},
                              child: Text("Resend Link".tr,style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: AppColors.primaryColor,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.underline,
                              decorationColor: AppColors.primaryColor,
                  
                              
                            
                              ),),
                            ),
                ],
              ),

                     
                     
                  ],
                )),
             ),
             CustomZisedBoxHeight(heightCustom: 10)
            ],
          ),
        ),
      ) ,
      )
    );
  }
}