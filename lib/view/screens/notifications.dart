import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:ween/controller/notification_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(NotificationControllerImp());
    return GetBuilder<NotificationControllerImp>(builder: (controller)=>
    Scaffold(
       backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        leading: IconButton(onPressed: (){
          controller.goToBack();
        }, icon: Icon(Icons.arrow_back,size: 20,color: AppColors.blackColors12,)),
        title:  Text("Notifications",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: AppColors.blackColors11,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            
                            
                          ),),
                          actions: [
                            IconButton(onPressed: (){}, icon: SvgPicture.asset("assets/icons/filtericon.svg",
                            color: AppColors.primaryColor,
                            width: 18,
                            height: 16,
                            ))
                          ],
      ),
      body: ListView(
        padding: EdgeInsets.only(left: 14,right: 14,top: 10,bottom: 20),
       
        children: [

           Text("Today",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                                              color: AppColors.blackColors9,
                                                              fontSize: 16,
                                                              fontWeight: FontWeight.w600,
                                                              
                                                              
                                        ),),
                                        CustomZisedBoxHeight(heightCustom: 5),
         
         

          Container(
            height: MediaQuery.of(context).size.height-190,
            child: ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.notificationsList.length,
              itemBuilder: (context,index){
              return 
              Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.all(10),
                margin: EdgeInsets.symmetric(vertical: 7),
                decoration: BoxDecoration(
                  
                  borderRadius: BorderRadius.circular(25),
                  color: AppColors.whiteColor8
                  
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  CircleAvatar(
                    radius: 25,
                   
                    backgroundImage:AssetImage(controller.notificationsList[index]["image"],),
                  ),
                  SizedBox(width: 10,),
                  SizedBox(
                    width: 240,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(controller.notificationsList[index]["name"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                                              color: AppColors.blackColor2,
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.w700,
                                                              
                                                              
                                        ),),
                                        
                                      ],
                                    ),
                                    CustomZisedBoxHeight(heightCustom: 5),
                                     
                                    Text(controller.notificationsList[index]["des"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppColors.blackColor2,
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      
                      
                                    ),
                                    softWrap: true,
                                  overflow: TextOverflow.clip,),
                                  CustomZisedBoxHeight(heightCustom: 8),

                                  Text(controller.notificationsList[index]["time"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                                              color: AppColors.blackColor2,
                                                              fontSize: 8,
                                                              fontWeight: FontWeight.w400,
                                                              
                                                              
                                        ),),
                      ],
                    ),
                  )
                ],),
              );
            }),
          ),
           Text("Older notifications",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                                              color: AppColors.blackColors9,
                                                              fontSize: 16,
                                                              fontWeight: FontWeight.w600,
                                                              
                                                              
                                        ),),
                                        CustomZisedBoxHeight(heightCustom: 5),
                                         Container(
            height: MediaQuery.of(context).size.height,
            child: ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.notificationsList.length,
              itemBuilder: (context,index){
              return 
              Container(
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.all(10),
                margin: EdgeInsets.symmetric(vertical: 7),
                decoration: BoxDecoration(
                  
                  borderRadius: BorderRadius.circular(25),
                  color: AppColors.whiteColor8
                  
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  CircleAvatar(
                    radius: 25,
                   
                    backgroundImage:AssetImage(controller.notificationsList[index]["image"],),
                  ),
                  SizedBox(width: 10,),
                  SizedBox(
                    width: 240,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(controller.notificationsList[index]["name"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                                              color: AppColors.blackColor2,
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.w700,
                                                              
                                                              
                                        ),),
                                        
                                      ],
                                    ),
                                    CustomZisedBoxHeight(heightCustom: 5),
                                     
                                    Text(controller.notificationsList[index]["des"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppColors.blackColor2,
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      
                      
                                    ),
                                    softWrap: true,
                                  overflow: TextOverflow.clip,),
                                  CustomZisedBoxHeight(heightCustom: 8),

                                  Text(controller.notificationsList[index]["time"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                                              color: AppColors.blackColor2,
                                                              fontSize: 8,
                                                              fontWeight: FontWeight.w400,
                                                              
                                                              
                                        ),),
                      ],
                    ),
                  )
                ],),
              );
            }),
          ),
          

        ],
      ),
    )
    );
  }
}