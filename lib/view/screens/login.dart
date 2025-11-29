import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/controller/login_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_button_wellcome_screen.dart';
import 'package:ween/view/widghets/custom_container_text_form_failed.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';
import 'package:ween/view/widghets/custom_text_password.dart';
import 'package:ween/view/widghets/sign_in_with.dart';
import 'package:ween/view/widghets/text_sign_up.dart';
import 'package:ween/view/widghets/you_have_and_not_have_account.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(LoginControllerImp());
    double width = MediaQuery.of(context).size.width;
    return 
    Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
      leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back,
      size: 24,
      color: AppColors.blackColor2,
      )),
      
      ),
      body: GetBuilder<LoginControllerImp>(builder: (controller)=>
      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
           TextSignUp(textSignUp: "Sign in to Ween",),
          
           CustomZisedBoxHeight(heightCustom: 15),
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
              
                    CustomZisedBoxHeight(heightCustom: 8),
                    CustomTextPasswordLoginScreen(customText: "Password",),
                    CustomContainetTextFormFailed(keyboardType: TextInputType.visiblePassword,hintText: "Password",
                       suffix:InkWell(onTap: (){
                        controller.showPassword();
                       },
                       child: Text("Show",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                        color: AppColors.primaryColor,
                        fontSize: 13,
                        fontWeight: FontWeight.w500
                       ),),
                       ),
                       obscureText: controller.isShowwPassword,
                    ),
                    CustomZisedBoxHeight(heightCustom: 15),
                    
                   
                    
                    CustomZisedBoxHeight(heightCustom: 18),
                   
                      
            CustomIconButtonWellcomeScreen(onTap: (){
              //         controller.showSnacBarRegister();
               
               controller.goToHomeScreen();
              },
              customTextButton: "Next",customColor: AppColors.primaryColor,),
                      
              CustomZisedBoxHeight(heightCustom: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                     onTap: (){
                       controller.goToResetPassword();
                       },
                     child: Text("Forgot Password?".tr,style: Theme.of(context).textTheme.titleLarge!.copyWith(color: AppColors.primaryColor,fontSize: 16,
                     decoration: TextDecoration.underline,
                     decorationColor: AppColors.primaryColor,
                     height: 1.4,
                     decorationThickness: 2
                     ),)),
                ],
              ),
              CustomZisedBoxHeight(heightCustom: 20),
              Row(
                children: [
                  Expanded(
                     child: Divider(
                         color: AppColors.gry2,
                           thickness: 1,
                   ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Text("OR".tr,style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.gry4,
                    fontWeight: FontWeight.w700,
                    fontSize: 12
                  ),),
                ),
                   Expanded(
                     child: Divider(
                         color: AppColors.gry,
                           thickness: 1,
                   ),
                ),
                ],
              ),
              CustomZisedBoxHeight(heightCustom: 20),
              SignInWith(onTap: (){},
              imagePath: "assets/images/face.png",
              textIcon: "Sign in with Facebook",
              ),
              CustomZisedBoxHeight(heightCustom: 10),
               SignInWith(onTap: (){},
              imagePath: "assets/images/google.png",
              textIcon: "Sign in with Google",
              ),
              CustomZisedBoxHeight(heightCustom: 30),
               YouHaveAndNotHaveAccountText(
                textHaveAccount: "Don’t have an account?",
                textINkwell: "Sign Up",
                onTap: (){
                  controller.goToSignUpScreen();
                },
              )

                     
                     
                  ],
                )),
             ),
             CustomZisedBoxHeight(heightCustom: 10)
            ],
          ),
        ),
      ) ,
      )
    )
    ;
  }
}

