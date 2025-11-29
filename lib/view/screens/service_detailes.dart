import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:ween/controller/service_detailes_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';

class ServiceDetailes extends StatelessWidget {
  const ServiceDetailes({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ServiceDetailesControllerImp());
    
    return GetBuilder<ServiceDetailesControllerImp>(builder: (controller)=>
    Scaffold(
       backgroundColor: AppColors.whiteColor,
      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        leading: IconButton(onPressed: (){
          controller.goToBack();
        }, icon: Icon(Icons.arrow_back,size: 20,color: AppColors.blackColors12,)),
        title:  Text(controller.nameService,style: Theme.of(context).textTheme.bodyMedium!.copyWith(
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
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 15),
        height: MediaQuery.of(context).size.height,
        child:Center(
          child: GridView.builder(
                  
                  // padding: EdgeInsets.only(bottom: 190),
                   itemCount: controller.detailesServicesList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
                  childAspectRatio: 0.8,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 6
                  ),
                   itemBuilder: (context,index){
                    return InkWell(
                    onTap: (){
                      controller.indexItemDetailesServices =index;
                      final serviceName = controller.detailesServicesList[index]["name"];
                      final serviceImgae = controller.detailesServicesList[index]["image"];
                      final rate = controller.detailesServicesList[index]["rate"];


                      if (serviceName != null) {
      controller.goToServiceDetailes(serviceName,serviceImgae,rate);
    } else {
      print("Service name is null at index: $index");
    }
                    },
                    child: Stack(
                      children: [
                        ClipRRect(
                                  borderRadius: BorderRadius.circular(15),
          
                         
                          child: SizedBox(
                                  width: 158,
                                  height: 266,
                                  child: Image.asset(
                                    controller.detailesServicesList[index]["image"],
                                   
                                    fit: BoxFit.cover,
                                  ),
                                ),
                         
                        ),
                         Positioned(
                                          top: 8,
                                          right: 15,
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
          
                                        Positioned(
                                          left: 8,
                                          bottom: 8,
                                          child: 
                                         Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                               Row(
                                 children: [
                                  Icon(Icons.star,size: 14,color: AppColors.goldColor,),
                                  CustomZisedBoxHeight(heightCustom: 2),
                                   Text(
                                              controller.detailesServicesList[index]["rate"],
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium!
                                                  .copyWith(fontSize: 13, fontWeight: FontWeight.w700,
                                                  color: AppColors.whiteColor
                                                  ),
                                            ),
                                            
                                             
                                     
                                 ],
                               ),
                             
                              
                             
                               Text(
                                          controller.detailesServicesList[index]["name"],
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .copyWith(fontSize: 14, fontWeight: FontWeight.w700,
                                              color: AppColors.whiteColor
                                              ),
                                        ),
                               CustomZisedBoxHeight(heightCustom: 2),
                               Text(
                                          controller.detailesServicesList[index]["desc"],
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium!
                                              .copyWith(fontSize: 10, fontWeight: FontWeight.w500,
                                              color: AppColors.whiteColor
                                              ),
                                        ),
                              
                                       
                        
                            ],
                          ),
                                        )
                      ],
                    ),
                    
                  );
                  
                   }),
        ),
      ),
    )
    );
  }
}