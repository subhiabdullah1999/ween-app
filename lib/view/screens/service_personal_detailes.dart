import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/get_core.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:ween/controller/service_personal_detailes_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_button_wellcome_screen.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';

class ServicePersonalDetailes extends StatelessWidget {
  const ServicePersonalDetailes({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ServicePersonalDetailesControllerImp());
    return GetBuilder<ServicePersonalDetailesControllerImp>(builder: (controller)=>
    Scaffold(
       backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        leading: IconButton(onPressed: (){
          controller.goToBack();
        }, icon: Icon(Icons.arrow_back,size: 20,color: AppColors.blackColors12,)),
        title:  Text("Doctor Details",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: AppColors.blackColors11,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            
                            
                          ),),
                          actions: [
                            IconButton(onPressed: (){
                              controller.isvaforite();
                                              controller.updateApp();
                            }, icon: Container(
                                              width: 35,
                                              height: 35,
                                              decoration: BoxDecoration(
                                                color: controller.isFavorit == true ? AppColors.redcolor2 : AppColors.whiteColor,
                                                shape: BoxShape.circle,
                                                border: Border.all(width: 1,color: AppColors.gry7),
                                                boxShadow: [
                                                  BoxShadow(
                                                    blurRadius: 1.2
                                                  )
                                                ]
                                              ),
                                              child: Center(
                                                child: SvgPicture.asset(
                                                  "assets/icons/heart.svg",
                                                  color: controller.isFavorit == true ? AppColors.whiteColor : AppColors.redcolor2,
                                                  width: 13,
                                                  height: 13,
                                                ),
                                              ),
                                            ),)
                          ],
      ),
      floatingActionButton:  CustomIconButtonWellcomeScreen(onTap: (){
        controller.goToChatsScreen();
        
             
              },
              customTextButton: "Chat",customColor: AppColors.primaryColor,),

      body: ListView(
        // padding: EdgeInsets.only(bottom: 10),
        children: [
          SizedBox(
            height: 290,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset("assets/images/ban.png"),
            
                Positioned(
                  bottom: 0,
                  left: MediaQuery.of(context).size.width/2-55,
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(border: Border.all(color: AppColors.gry7),borderRadius: BorderRadius.circular(25)),
                        child: Stack(
                              clipBehavior: Clip.none,
                      
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(25),
                              
                            
                            
                            child: Image.asset(controller.imageService,fit: BoxFit.cover,
                            width: 89,
                            height: 93,
                            ),
                                      ),
                                      Positioned(
                                        top: 2,
                                        right: -5,
                                        child: CircleAvatar(
                                        radius: 8,
                                        backgroundColor: AppColors.primaryColor,))
                          ],
                        ),
                      ),
                      CustomZisedBoxHeight(heightCustom: 10),
                      Text(controller.nameService,style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                  color: AppColors.blackColors11,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  
                                  
                                ),),
                                 Text("Cardiology ",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                  color: AppColors.blackColors11,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  
                                  
                                ),),
                      CustomZisedBoxHeight(heightCustom: 10),
                      Row(
                        children: [
                          Icon(Icons.star,size: 14,color: AppColors.goldColor,),
                          SizedBox(width: 5,),
                           Text(controller.rate,style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                  color: AppColors.goldColor,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  
                                  
                                ),),
                          SizedBox(width: 5,),
                          InkWell(
                            onTap: (){
                              controller.goToAllREviwesScreen();
                            },
                            child:  Text("All reviews",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                  color: AppColors.goldColor,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.gry13
                                  
                                  
                                ),),
                          )
            
            
                        ],
                      )
            
            
            
                    ],
                  ))
              ],
            ),
          ),
          CustomZisedBoxHeight(heightCustom: 12),
          Container(
            height: 185,
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.symmetric(horizontal: 14,vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: AppColors.whiteColor,
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, 0),
                  blurRadius: 20,
                  color: AppColors.blackColor.withOpacity(0.08) 
                )
              ],
              
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                       Text("Country",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                  color: AppColors.blackColors11,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                
                                  
                                ),),
                                CustomZisedBoxHeight(heightCustom: 10),
                                Row(
                                  children: [
                                    SvgPicture.asset("assets/icons/Location.svg",
                                    color: AppColors.primaryColor,
                                    width: 14,
                                    height: 16,
                                    ),
                                    SizedBox(width: 8,),
                                     Text("Germany, Baden-Württemberg ",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                  color: AppColors.blackColors11.withOpacity(0.6),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                
                                  
                                ),),
                               


                                  ],
                                ),
                                 CustomZisedBoxHeight(heightCustom: 10),
                                Container(
                                  height: 94,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15)
                                  ),
                                  child: Image.asset("assets/images/map1.png",fit: BoxFit.cover,),
                                )
              ],
            ),
          ),
          CustomZisedBoxHeight(heightCustom: 15),
           Container(
            height: 125,
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.symmetric(horizontal: 14,vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: AppColors.whiteColor,
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, 0),
                  blurRadius: 20,
                  color: AppColors.blackColor.withOpacity(0.08) 
                )
              ],
              
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                       Text("Working hours",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                  color: AppColors.blackColors11,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                
                                  
                                ),),
                                CustomZisedBoxHeight(heightCustom: 10),
                                Row(
                                  children: [
                                    Text("Monday to Friday:",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                      color: AppColors.blackColors11.withOpacity(0.6),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                    
                                      
                                    ),),
                                    SizedBox(width: 5,),
                                    Text("9:00 AM – 6:00 PM",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                      color: AppColors.primaryColor,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                    
                                      
                                    ),),
                                  ],
                                ),
                                 CustomZisedBoxHeight(heightCustom: 7),
                                Row(
                                  children: [
                                    Text("Saturday: ",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                      color: AppColors.blackColors11.withOpacity(0.6),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                    
                                      
                                    ),),
                                    SizedBox(width: 5,),
                                    Text("10:00 AM – 2:00 PM",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                      color: AppColors.primaryColor,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                    
                                      
                                    ),),
                                  ],
                                ),
                                CustomZisedBoxHeight(heightCustom: 7),
                                Row(
                                  children: [
                                    Text("Sunday: ",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                      color: AppColors.blackColors11.withOpacity(0.6),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                    
                                      
                                    ),),
                                    SizedBox(width: 5,),
                                    Text("Closed",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                      color: AppColors.redcolor,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                    
                                      
                                    ),),
                                  ],
                                ),
                                
              ],
            ),
          ),
          CustomZisedBoxHeight(heightCustom: 15),
           Container(
            height: 125,
            margin: EdgeInsets.symmetric(horizontal: 20),
            padding: EdgeInsets.symmetric(horizontal: 14,vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: AppColors.whiteColor,
              boxShadow: [
                BoxShadow(
                  offset: Offset(0, 0),
                  blurRadius: 20,
                  color: AppColors.blackColor.withOpacity(0.08) 
                )
              ],
              
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                       Text("Summary",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                  color: AppColors.blackColors11,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                
                                  
                                ),),
                                CustomZisedBoxHeight(heightCustom: 10),
                                Text("Dr. Maria Waston is the top most Cardiologist specialist in Nanyang Hospotalat London. She is available for private consultation. ",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                  color: AppColors.blackColors11.withOpacity(0.6),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  
                                  
                                ),
                                softWrap: true,
                                overflow: TextOverflow.clip,
                                ),
                                 
                                
              ],
            ),
          ),
          CustomZisedBoxHeight(heightCustom: 15),
          Container(margin: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.image, color: AppColors.primaryColor,size: 25,),
                  SizedBox(width: 10,),
                  Text("Gallery",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                  color: AppColors.primaryColor,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                
                                  
                                ),),
                ],
              ),
              SizedBox(
                width: 127,
                child: Divider(color: AppColors.primaryColor,thickness: 5,)),
                CustomZisedBoxHeight(heightCustom: 10),
                SizedBox(
                  height: 370,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    // padding: EdgeInsets.only(bottom: 30),
                    itemCount: controller.galleryList.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3,
                    childAspectRatio: 0.9,
                    crossAxisSpacing: 5,
                    mainAxisSpacing: 5

                    ),
                   itemBuilder: (context,index){
                    return  
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(controller.galleryList[index],width: 106,height: 106,fit: BoxFit.cover,),)
                    ; 

                   }
                   

                   ),
                ),
                CustomZisedBoxHeight(heightCustom: 30)
            ],
          ),
          ),

          

          CustomZisedBoxHeight(heightCustom: 50)
        ],
      ),


    )
    );
  }
}