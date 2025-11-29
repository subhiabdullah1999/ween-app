import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/controller/sign_up_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/core/constans/appimage.dart';
import 'package:ween/core/functions/validinput.dart';
import 'package:ween/view/widghets/custom_button_wellcome_screen.dart';
import 'package:ween/view/widghets/custom_container_text_form_failed.dart';
import 'package:ween/view/widghets/custom_number_mobile_text_form.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';
import 'package:ween/view/widghets/custom_text_password.dart';
import 'package:ween/view/widghets/text_sign_up.dart';
import 'package:ween/view/widghets/you_have_and_not_have_account.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
     Get.put(SignUpControllerImp());
     double width = MediaQuery.of(context).size.width;
    return GetBuilder<SignUpControllerImp>(builder: (controller)=>
     Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
      leading: IconButton(onPressed: (){}, icon: Icon(Icons.arrow_back,
      size: 24,
      color: AppColors.blackColor2,
      )),
      ),
      body:SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
           TextSignUp(textSignUp: "Sign up to Ween",),
          
           CustomZisedBoxHeight(heightCustom: 15),
             Form(
               child: Container(
                width: width,
                // margin: EdgeInsets.symmetric(horizontal: 38),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                      CustomTextPasswordLoginScreen(customText: "Full Name",),
                     CustomContainetTextFormFailed(keyboardType: TextInputType.visiblePassword,hintText: "Ayomide Usman",
                   
                  ),
                  CustomZisedBoxHeight(heightCustom: 8),

                   CustomTextPasswordLoginScreen(customText: "Country",),
                   DropdownButtonFormField(
                     isExpanded: false,
                     value: 1,
                       decoration: InputDecoration(fillColor: AppColors.gry3.withOpacity(0.2),filled: true,
                       border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),
                       
                       borderSide: BorderSide(color: AppColors.gry2,width: 1),
                       
                       ),contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 2),
                       
                       
                       
                       
                       ),
                     items: 
                     [
                       DropdownMenuItem(value: 1
                       ,child: Text("سوريا")),
                     DropdownMenuItem(value: 2,
                       child: Text("السعودية")),
                        DropdownMenuItem(value: 3,
                       child: Text("العراق")),
                       
                        DropdownMenuItem(value: 4,
                       child: Text("الامارات")),
                     DropdownMenuItem(
                       value: 5,
                       child: Text("المانيا"))
                       ],
                      onChanged: (onchange)
                      {
                      if(onchange==1){
                       controller.myServices.sharedPreferences.setString("roletype", "1");
                   
                      }else{
                       if(onchange==2){
                       controller.myServices.sharedPreferences.setString("roletype", "2");
                   
                       }else{
                                      if(onchange==3){
                       controller.myServices.sharedPreferences.setString("roletype", "3");
                   
                       }else{
                                       if(onchange==4){
                       controller.myServices.sharedPreferences.setString("roletype", "4");
                   
                       }else{
                                       if(onchange==5){
                       controller.myServices.sharedPreferences.setString("roletype", "5");
                   
                       }
                   
                       }
                       }
                      }
                     
                   
                      }
                       print("conmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmm");
                      print(controller.myServices.sharedPreferences.getString("roletype"));
                      print("conmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmmm");
                   
                       controller.update();
                       print("========================================$onchange=====================================");
                      },),
                   CustomZisedBoxHeight(heightCustom: 8),
                     CustomTextPasswordLoginScreen(customText: "Mobile Number",),
                    CustomNumberMobileWidget(
                                    fullNumber: (val) {
                                      // controller.fullphonenumber =
                                      //     val!.completeNumber;
                                      // print(controller.fullphonenumber);
                                    },
                                    valid: (valeu) {
                                      return validInput(valeu!, 3, 20, "phone");
                                    },
                                    mycontroller: controller.phonenumber,
                                    keyboardType: TextInputType.phone,
                                    hintText: "Phone number",
                                    iconData: Icons.mobile_friendly_outlined),
                    // Text("Phone number",style: Theme.of(context).textTheme.bodyMedium,textAlign: TextAlign.start,),
                    CustomZisedBoxHeight(heightCustom: 8),
                    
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
                    Container(
                      padding: EdgeInsets.only(top: 14,right: 16,bottom: 14,left: 16),
                      decoration: BoxDecoration(
                        color: AppColors.redcolor3.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(8)
                      ),
                      child: InkWell(
                        onTap: (){},
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("By selecting Next, i agree to Ween’s terms of service, Payment",
                            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              color: AppColors.redcolor3,
                              fontSize: 11,
                              letterSpacing: -0.03,
                              fontWeight: FontWeight.w400
                        
                            ),
                            
                            ),
                             Text("Terms of Service & Privacy Policy.",
                            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              color: AppColors.redcolor3,
                              fontSize: 11,
                              letterSpacing: -0.03,
                              fontWeight: FontWeight.w400
                        
                            ),
                            
                            ),
                          ],
                        ),
                      ),

                    ),
                   
                    
                    CustomZisedBoxHeight(heightCustom: 18),
                   
                      
            CustomIconButtonWellcomeScreen(onTap: (){
              //         controller.showSnacBarRegister();
               
               controller.goToVeryficationCode();
              },
              customTextButton: "Next",customColor: AppColors.primaryColor,),
                      
              CustomZisedBoxHeight(heightCustom: 20),
              YouHaveAndNotHaveAccountText(
                textHaveAccount: "Already have an account?",
                textINkwell: "Sign In",
                onTap: (){
                  controller.goToLoginScreen();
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
    ));
  }
}




