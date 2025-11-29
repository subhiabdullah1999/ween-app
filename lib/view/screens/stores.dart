import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/controller/stores_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';
import 'package:ween/view/widghets/icon_chat_and_notification.dart';

class Stores extends StatelessWidget {
  const Stores({super.key});

  @override
  Widget build(BuildContext context) {
   Get.put(StoresControllerImp());
    return GetBuilder<StoresControllerImp>(builder: (controller)=>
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
              Text("Explore",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppColors.blackColor2,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      
                    ),),
                    CustomZisedBoxHeight(heightCustom: 10),
                    SizedBox(
                      // padding: EdgeInsets.only(bottom: 210),
                      height: MediaQuery.of(context).size.height,
                      child: ListView.builder(
                        padding: EdgeInsets.only(bottom: 210),
                        itemCount: controller.stores.length,
                        itemBuilder: (context,index){
                        return 
                        InkWell(
                          onTap: (){
                            controller.indexeStoresItem=index;
                            final nameStore = controller.stores[index]["name"];
                            controller.goToStorDetailesController(nameStore);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Stack(
                                children: [
                                  Image.asset(controller.stores[index]["image"],
                                  fit: BoxFit.cover,
                                  width: MediaQuery.of(context).size.width,
                                  height: 140,
                                  ),
                                  Positioned(
                                    right: 12,
                                    top: 10,
                                    child:InkWell(
                                      onTap: (){},
                                      child: Container(
                                        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 6),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(59),
                                          color: AppColors.gry12.withOpacity(0.45)
                                        ),
                                        child: Text(controller.stores[index]["number"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppColors.whiteColor,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      
                                          ),),
                                      ),
                                    )
                                     ),
                                      Positioned(
                                    left: 12,
                                    bottom: 10,
                                    child:Text(controller.stores[index]["name"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                                        color: AppColors.whiteColor,
                                                        fontSize: 15,
                                                        fontWeight: FontWeight.w700,
                                                        
                                                      ),)
                                     )
                                ],
                              ),
                            ),
                          ),
                        ) ;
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