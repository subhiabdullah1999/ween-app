import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/instance_manager.dart';
import 'package:get/state_manager.dart';
import 'package:ween/controller/chats_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';

class Chats extends StatelessWidget {
  const Chats({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ChatsControllerImp());
    return GetBuilder<ChatsControllerImp>(builder: (controller)=>
    Scaffold(
      backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        leading: IconButton(onPressed: (){
          controller.goToBack();
        }, icon: Icon(Icons.arrow_back,size: 20,color: AppColors.blackColors12,)),
        title:  Text("Chats",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: AppColors.blackColors11,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            
                            
                          ),),
                          actions: [
                            IconButton(onPressed: (){}, icon: Icon(Icons.search),color:AppColors.primaryColor ,
                            iconSize: 24,
                            )
                          ],
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 14,vertical: 10),
        child: ListView(
          children: [
            Text("Today",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: AppColors.primaryColor,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            
                            
                          ),),

                          CustomZisedBoxHeight(heightCustom: 15),
                          SizedBox(
                            height: MediaQuery.of(context).size.height,
                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              padding: EdgeInsets.only(
                                bottom: 30
                              ),
                              itemCount: controller.chatsList.length,
                              itemBuilder: (context,index){
                              return InkWell(
                                onTap: (){
                                  controller.goToChatScreen(controller.chatsList[index]["name"],
                                   controller.chatsList[index]["image"],
                                   controller.chatsList[index]["des"]
                                   );
                                },
                                child: Container(
                                  margin: EdgeInsets.symmetric(vertical: 8 ),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        radius: 26,
                                        backgroundImage: AssetImage(controller.chatsList[index]["image"]),
                                      ),
                                      SizedBox(
                                        width: 7,
                                      ),
                                       Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                         children: [
                                           Text(controller.chatsList[index]["name"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                                                       color: AppColors.blackColors14,
                                                                       fontSize: 15,
                                                                       fontWeight: FontWeight.w500,
                                                                       
                                                                       
                                                                     ),),
                                                                     CustomZisedBoxHeight(heightCustom: 5),
                                                                     Text(controller.chatsList[index]["des"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                                                       color: AppColors.gry16,
                                                                       fontSize: 13,
                                                                       fontWeight: FontWeight.w400,
                                                                       
                                                                       
                                                                     ),),
                                         ],
                                       ),
                                
                                    ],
                                  ),
                                ),
                              );
                            }),
                          )
            
        
          ],
        ),
      ),

    )
    );
  }
}