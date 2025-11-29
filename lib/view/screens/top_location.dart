import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:ween/controller/top_location_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';

class TopLocation extends StatelessWidget {
  const TopLocation({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(TopLocationControllerImp());
    return GetBuilder<TopLocationControllerImp>(builder: (controller)=>
    Scaffold(
       backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        leading: IconButton(onPressed: (){
          controller.goToBack();
        }, icon: Icon(Icons.arrow_back,size: 20,color: AppColors.blackColors12,)),
        title:  Text("Top Locations",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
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
      body: Container(
        padding: EdgeInsets.all(10),

        
        height: MediaQuery.of(context).size.height,
        child:  GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,childAspectRatio: 0.745,
          mainAxisSpacing: 6,
          crossAxisSpacing: 6
          ),
         
          itemCount: controller.topLocation.length,
          itemBuilder: (context,index){
          return  InkWell(
            onTap: (){
              controller.indexItemTopLocation=index;
              controller.goToLocationDetailScreen();
            },
            child: Container(
              height: 215,
              width: 327,
              padding: EdgeInsets.only(bottom: 16,right: 8,left: 8,top: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: AppColors.whiteColor8
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child:Stack(
                      children: [
                        Image.asset(controller.topLocation[index]["image"],
                        width: 144,
                        height: 174,
                        fit: BoxFit.cover,
                        ),
                         Positioned(
                top: 8,
                left: 10,
                child: InkWell(
                  onTap: (){
                    controller.isvaforite();
                    controller.updateApp();
                    
                    
                  },
                  child: Container(
                    // width: 25,
                    // height: 25,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color:AppColors.primaryColor,
                       borderRadius: BorderRadius.circular(8),
                      // shape: BoxShape.circle
                    ),
                    child: Center(
                      child: Text("#${index+1}")
                    ),
                  ),
                ),
              ),
                      ],
                    ) ,),
                    CustomZisedBoxHeight(heightCustom: 10),
                     Padding(
                      
                       padding: const EdgeInsets.only(left: 10),
                       child: Text(
                                  controller.topLocation[index]["name"],
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium!
                                      .copyWith(fontSize: 12, fontWeight: FontWeight.w700,
                                      color: AppColors.blackColor2
                                      ),
                                ),
                     ),
                   
                     
        
        
                ],
              ),
                
            ),
          )
          ;
        }, ),
      ),
    )
    );
  }
}