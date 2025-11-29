import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/controller/services_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';
import 'package:ween/view/widghets/icon_chat_and_notification.dart';

class Services extends StatelessWidget {
  const Services({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ServicesControllerImp());
    return   GetBuilder<ServicesControllerImp>(builder: (controller)=>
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
              Text("Services",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppColors.blackColor2,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      
                    ),),
                    CustomZisedBoxHeight(heightCustom: 10),
                    SizedBox(
                      // padding: EdgeInsets.only(bottom: 175),
                      height: MediaQuery.of(context).size.height,
                      child: 
                      GridView.builder(
                        itemCount: controller.servsices.length,
                        padding: EdgeInsets.only(bottom: 190),
                        gridDelegate: (
                        
                        SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4,
                        mainAxisSpacing: 10,
      crossAxisSpacing: 15,
      childAspectRatio: 0.7,
                        
                        )), itemBuilder: (context,index){
                          return 
                          InkWell(
                            onTap: (){
                              controller.indexServicesItem=index;
                               final serviceName = controller.servsices[index]["name"];
    if (serviceName != null) {
      controller.goToServiceDetailes(serviceName);
    } else {
      print("Service name is null at index: $index");
    }
                            },
                            child: Column(children: [
                              ClipRRect(
                               
                                borderRadius: BorderRadius.circular(39),
                                child: Image.asset(controller.servsices[index]["image"],
                                fit: BoxFit.cover,
                                 width: 70,
                                height: 70,
                                ),
                              ),
                              CustomZisedBoxHeight(heightCustom: 5),
                               Text(controller.servsices[index]["name"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                            color: AppColors.blackColor2,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            overflow: TextOverflow.ellipsis
                                            
                                          ),),
                            ],),
                          )
                          ;
                        })
                      
                    ),
            ],
          ),
        ),
      ),
      )
    );
  }
}