import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/utils.dart';
import 'package:ween/controller/become_provider_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/core/functions/validinput.dart';
import 'package:ween/view/widghets/custom_button_wellcome_screen.dart';
import 'package:ween/view/widghets/custom_container_text_form_failed.dart';
import 'package:ween/view/widghets/custom_number_mobile_text_form.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';
import 'package:ween/view/widghets/custom_text_password.dart';

class BecomeProvider extends StatelessWidget {
  const BecomeProvider({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(BecomeProviderControllerImp());
    return 
    GetBuilder<BecomeProviderControllerImp>(builder: (controller)=>
    Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        leading: IconButton(onPressed: (){
          controller.goBack();
        }, icon: Icon(Icons.arrow_back,size: 20,color: AppColors.blackColors12,)),
        title:  Text("Become a provider",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: AppColors.blackColors11,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            
                            
                          ),),
      ),
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
         
          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 20),
          child: Column(
            
            children: [
               Form(
               child: Container(
                width: MediaQuery.of(context).size.width,
                // margin: EdgeInsets.symmetric(horizontal: 38),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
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

                  CustomZisedBoxHeight(heightCustom: 10),
                  CustomTextPasswordLoginScreen(customText: "Location",),
                     CustomContainetTextFormFailed(keyboardType: TextInputType.text,hintText: "",
                   
                  ),
                                    CustomZisedBoxHeight(heightCustom: 10),
                  CustomTextPasswordLoginScreen(customText: "Service Description",),
                   CustomContainetTextFormFailed(keyboardType: TextInputType.text,hintText: "",
                    maxLines: 5,
                   
                                     ),
                  CustomZisedBoxHeight(heightCustom: 20),
                  CustomIconButtonWellcomeScreen(onTap: (){
              controller.showDialogDone();
              },
              customTextButton: "Submit for Review",customColor: AppColors.primaryColor,),

                 
                   
              
                      CustomZisedBoxHeight(heightCustom: 35)
             
                     
                     
                  ],
                )),
             )
            ],
          ),
        ),
      ),
    )
    )
    ;
  }
}