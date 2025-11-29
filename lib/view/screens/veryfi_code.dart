import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/controller/veryfi_code_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/button_confirm.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';
import 'package:ween/view/widghets/otp_text_form.dart';
import 'package:ween/view/widghets/text_sign_up.dart';
import 'package:ween/view/widghets/title_signup_and_signin.dart';

class VeryfiCode extends StatelessWidget {
  const VeryfiCode({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(VeryfiCodeControllerImp());
    return SafeArea(
        child:GetBuilder<VeryfiCodeControllerImp>(builder: (controller)=>
         Scaffold(
          backgroundColor: AppColors.whiteColor,
          appBar:  AppBar(
        backgroundColor: AppColors.whiteColor,
      leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back,
      size: 24,
      color: AppColors.blackColor2,
      )),
      ),
          body: Container(
            padding: EdgeInsets.symmetric(horizontal: 14),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  TextSignUp(textSignUp: "Verify your email address",),
                  CustomZisedBoxHeight(heightCustom: 10),
                   Text( "Enter the code that was sent to your email address",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.gry4,
                    fontSize: 14,
                    fontWeight: FontWeight.w400
                   ),),
                   Text( "ayomideusman606@yahoo.com",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.blackColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w400
                   ),),
               
                 
                 SizedBox(height: 40,),
                  OtpTextForm(
                    onSubmit: (value){
                      controller.goToLoginScreen();
                    },
                  ),
                  SizedBox(height: 15,),
                  SizedBox(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Did not receive the code?".tr, style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.blackColor2
                        ),),
                        SizedBox(width: 1,),
                        InkWell(
                          onTap: controller.canResend
                              ? () => controller.resendCode()
                              : null,
                          child: Text("Resend Code".tr,style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: AppColors.primaryColor,
                          fontSize: 14,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.primaryColor,

                          
                        
                          ),),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                     Text(
          controller.canResend
              ? "${"Time remaining".tr}: 0" // عندما ينتهي العد
              : "${"Time remaining".tr}: ${controller.countdownSeconds}", // عرض العداد
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: AppColors.gry3),
        ),
                    ],
                  ),
    
                   
                   
                     SizedBox(height: 20,),
                        

                  ],
                 ))
                    
               
                    
              ),
            ),
          ),
        );
  }
}