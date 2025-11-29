import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:ween/controller/profile_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/core/functions/validinput.dart';
import 'package:ween/view/widghets/custom_container_text_form_failed.dart';
import 'package:ween/view/widghets/custom_number_mobile_text_form.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';
import 'package:ween/view/widghets/custom_text_password.dart';
import 'package:ween/view/widghets/icon_button_myprofile_and_following.dart';
import 'package:ween/view/widghets/icon_chat_and_notification.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ProfileControllerImp());
    return GetBuilder<ProfileControllerImp>(builder: (controller)=>
     Scaffold(
       backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,

        title: InkWell(
          onTap: (){},
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            width: 154,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: AppColors.gry7,width: 1)
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(Icons.pin_drop, color: AppColors.primaryColor,size: 15,),
                SizedBox(width: 5,),
                Text("Jakarta, Indonesia",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.w500
                ),),
                Icon(Icons.arrow_circle_down,size: 15,color: AppColors.primaryColor,)
              ],
            ),
          ),
        ),
        actions: [
           IconChatAndNotification(
            onTap: (){},
            iconData: Icons.chat_rounded,
          ),
          SizedBox(width: 5,),
          
           IconChatAndNotification(
            onTap: (){
              controller.goToNotificationsScreen();

            },
            iconData: Icons.notifications_outlined,
          )
        ],
        actionsPadding: EdgeInsets.symmetric(horizontal: 5),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 14),
        child: SingleChildScrollView(
          child: 
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Profile",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppColors.blackColor2,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      
                    ),),
                    CustomZisedBoxHeight(heightCustom: 10),
                   SizedBox(
                    width: MediaQuery.of(context).size.width,
                     child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                      
                        Stack(
                          children: [
                            ClipRRect(
                             borderRadius: BorderRadius.circular(50),
                             child: Image.asset("assets/images/user.jpg",fit: BoxFit.cover,
                             width: 100,
                             height: 100,
                             ),
                            ),
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: InkWell(
                              onTap: (){},
                              child: CircleAvatar(
                                radius: 15,
                                backgroundColor: AppColors.primaryColor,
                                child: Icon(Icons.edit_sharp, size: 12,color: AppColors.whiteColor,),
                              ),
                            ))
                          ],
                        ),
                        CustomZisedBoxHeight(heightCustom: 7),
                        Text("Mathew Adam",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppColors.grydark,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.03
                      
                    ),),
                        CustomZisedBoxHeight(heightCustom: 2),
                         Text("mathew@email.com",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppColors.grydark2,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.03
                      
                    ),),


                      ],
                     ),
                   ),
                        CustomZisedBoxHeight(heightCustom: 12),
                        Container(
                          width: MediaQuery.of(context).size.width,
                          height: 55,
                          padding: EdgeInsets.all(8),
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),
                            color: AppColors.whiteColor8
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              IconButtonMyProfileAndFollwing(
                                onTap: (){
                                   controller.indexTab=0;
        controller.updateapp();
                                },
                                iconcolor: controller.indexTab==0?AppColors.whiteColor:
          AppColors.whiteColor8,
          textcolor: controller.indexTab==0?AppColors.primaryColor:AppColors.gry13,
           textIcon: "My Profile",
                              ),
                              IconButtonMyProfileAndFollwing(
                                onTap: (){
                                   controller.indexTab=1;
        controller.updateapp();
                                },
                                iconcolor: controller.indexTab==0?AppColors.whiteColor8:
          AppColors.whiteColor,
          textcolor: controller.indexTab==0?AppColors.gry13:AppColors.primaryColor,
           textIcon: "My Favorites",
                              )

                            ],
                          ),
                        ),

                         CustomZisedBoxHeight(heightCustom: 18),
                         controller.indexTab==0?
             Form(
               child: Container(
                width: MediaQuery.of(context).size.width,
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

                  CustomZisedBoxHeight(heightCustom: 10),

                  for(int i=0; i<3 ; i++)
                  
                  Column(
                    children: [
                      ListTile(
                        title: Text(controller.textTile[i],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.blackColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          
                          
                        ),),
                        leading: SvgPicture.asset(controller.imageTile[i],color: AppColors.primaryColor,
                        width: 19,
                        height: 20,
                        ),
                        trailing:i==1?
                        Container(
                          width: 90,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                               Text("English",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: AppColors.gry15,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            
                            
                          ),),
                          SizedBox(width: 20,),
                          
                              SvgPicture.asset("assets/icons/04.svg",color: AppColors.primaryColor,
                              width: 19,
                              height: 20,
                              ),
                            ],
                          ),
                        )
                        : SvgPicture.asset("assets/icons/04.svg",color: AppColors.primaryColor,
                        width: 19,
                        height: 20,
                        ),
                        onTap: (){
                          controller.indexScreen=i;
                          controller.goToScreens();
                        },
                      ),
                      Divider(
                        color: AppColors.gry14,
                        thickness: 1,

                      ),

                     

                    ],
                  ),
                   ListTile(
                        title: Text("Delete My Account",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.blackColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          
                          
                        ),),
                        leading:Icon(Icons.delete, color: AppColors.primaryColor,),
                       
                        onTap: (){},
                      ),
                        Divider(
                        color: AppColors.gry14,
                        thickness: 1,

                      ),
                      ListTile(
                        title: Text("Log Out",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: AppColors.blackColor,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          
                          
                        ),),
                        leading:SvgPicture.asset("assets/icons/05.svg",color: AppColors.primaryColor,
                        width: 19,
                        height: 20,
                        ),
                       
                        onTap: (){},
                      ),
              
                   
              
                      CustomZisedBoxHeight(heightCustom: 35)
             
                     
                     
                  ],
                )),
             ):
             SizedBox(
              height: MediaQuery.of(context).size.height,
               child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                // padding: EdgeInsets.only(bottom: 190),
                 itemCount: controller.viewedPlaced.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
                childAspectRatio: 0.8,
                mainAxisSpacing: 10,
                crossAxisSpacing: 6
                ),
                 itemBuilder: (context,index){
                  return InkWell(
                  onTap: (){
                    controller.indexItemViewedPlace =index;
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal:8,vertical: 16 ),
                    margin: EdgeInsets.symmetric(horizontal: 5),
                    width: 160,
                    height: 227,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: AppColors.whiteColor8
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: SizedBox(
                              width: 144,
                              height: 160,
                              child: Stack(
                                
                                children: [
                                  Image.asset(
                                    controller.viewedPlaced[index]["image"],
                                    width: 144,
                                    height: 160,
                                    fit: BoxFit.cover,
                                  ),
                                  Positioned(
                                    top: 8,
                                    right: 10,
                                    child: InkWell(
                                      onTap: () {
                                        controller.isvaforite();
                                        controller.updateApp();
                                      },
                                      child: Container(
                                        width: 25,
                                        height: 25,
                                        decoration: BoxDecoration(
                                          color: controller.isFavorit == true ? AppColors.redcolor2 : AppColors.whiteColor,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: SvgPicture.asset(
                                            "assets/icons/heart.svg",
                                            color: controller.isFavorit == true ? AppColors.whiteColor : AppColors.redcolor2,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        CustomZisedBoxHeight(heightCustom: 6),
                         Padding(
                           padding: const EdgeInsets.only(left: 8),
                           child: Text(
                                      controller.viewedPlaced[index]["name"],
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium!
                                          .copyWith(fontSize: 12, fontWeight: FontWeight.w700,
                                          color: AppColors.blackColor2
                                          ),
                                    ),
                         ),
                         CustomZisedBoxHeight(heightCustom: 10),
                         Padding(
                           padding: const EdgeInsets.only(left: 8),
                           child: Row(
                             children: [
                              Icon(Icons.star,size: 9,color: AppColors.goldColor,),
                              CustomZisedBoxHeight(heightCustom: 2),
                               Text(
                                          controller.viewedPlaced[index]["rate"],
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .copyWith(fontSize: 8, fontWeight: FontWeight.w700,
                                              color: AppColors.gry12
                                              ),
                                        ),
                                        SizedBox(width: 6,),
                                         Icon(Icons.pin_drop_outlined,size: 9,color: AppColors.primaryColor,),
                              CustomZisedBoxHeight(heightCustom: 2),
                               Text(
                                          controller.viewedPlaced[index]["location"],
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .copyWith(fontSize: 8, fontWeight: FontWeight.w700,
                                              color: AppColors.gry12,
                                              overflow: TextOverflow.ellipsis
                                              ),
                                        ),
               
                             ],
                           ),
                         ),
                       
               
                  
                      ],
                    ),
                  ),
                  
                );
                
                 }),
             ),

                   
            ],
          ),
        ),
      ),
      )
    );
  }
}

