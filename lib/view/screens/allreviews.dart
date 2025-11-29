import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:get/instance_manager.dart';
import 'package:get/utils.dart';
import 'package:ween/controller/allreviews_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_button_wellcome_screen.dart';
import 'package:ween/view/widghets/custom_reviwes.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';

class Allreviews extends StatelessWidget {
  const Allreviews({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AllreviewsControllerImp());
    return GetBuilder<AllreviewsControllerImp>(builder: (controller)=>
    Scaffold(
       appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        leading: IconButton(onPressed: (){
          controller.goToBack();
        }, icon: Icon(Icons.arrow_back,size: 20,color: AppColors.blackColors12,)),
        title:  Text("All Reviews",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            color: AppColors.blackColors11,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            
                            
                          ),),
                          
      ),
      floatingActionButton:  CustomIconButtonWellcomeScreen(onTap: (){
        controller.showDialogDone();
        
             
              },
              customTextButton: "Add Your Rating",customColor: AppColors.primaryColor,),

      body: ListView(
        padding: EdgeInsets.only(left: 14,right: 14,top: 10,bottom: 20),
       
        children: [
          Container(
            width: MediaQuery.of(context).size.width,
            height: 146,
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              
              borderRadius: BorderRadius.circular(6),
              color: AppColors.whiteColor8
            ),
            child: Row(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomReviwes(
                      textCustom: "5",
                      widthCustom: 150,
                    ),
                    CustomZisedBoxHeight(heightCustom: 5),
                    CustomReviwes(
                      textCustom: "4",
                      widthCustom: 106,
                    ),
                     CustomZisedBoxHeight(heightCustom: 5),
                    CustomReviwes(
                      textCustom: "3",
                      widthCustom: 60,
                    ),
                     CustomZisedBoxHeight(heightCustom: 5),
                    CustomReviwes(
                      textCustom: "2",
                      widthCustom: 19,
                    ), CustomZisedBoxHeight(heightCustom: 5),
                    CustomReviwes(
                      textCustom: "1",
                      widthCustom: 6,
                    ),
                
                ],),
                Expanded(child: Container()),
                Column(
                  children: [
                    Text("4.0",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.blackColor2,
                    fontSize: 40,
                    fontWeight: FontWeight.w700,
                    
                    
                                  ),),
                                  CustomZisedBoxHeight(heightCustom: 5),
                                  Row(
                                    children: [
                                      for(int i =0; i<5;i++)
                                  Padding(
                                    padding: const EdgeInsets.all(2.0),
                                    child: Icon(Icons.star,color: i==4?AppColors.whiteColor9:AppColors.goldColor,size: 16,),
                                  ),
                                    ],
                                  ),
                                  CustomZisedBoxHeight(heightCustom: 10),
                                  Text("52 Reviews",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.blackColor2,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    
                    
                                  ),),
                  ],
                ),

              ],
            ),
          ),
          CustomZisedBoxHeight(heightCustom: 15),

          Container(
            height: MediaQuery.of(context).size.height,
            child: ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: controller.reviewsList.length,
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
                   
                    backgroundImage:AssetImage(controller.reviewsList[index]["image"],),
                  ),
                  SizedBox(width: 8,),
                  SizedBox(
                    width: 240,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(controller.reviewsList[index]["name"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                                                              color: AppColors.blackColor2,
                                                              fontSize: 12,
                                                              fontWeight: FontWeight.w700,
                                                              
                                                              
                                        ),),
                                        SizedBox(
                                          child: Row(
                                            children: [Padding(
                                              padding: const EdgeInsets.all(2.0),
                                              child: Icon(Icons.star,size: 12,
                                                                                      color:AppColors.goldColor ,
                                                                                      ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(2.0),
                                              child: Icon(Icons.star,size: 12,
                                                                                      color:AppColors.goldColor ,
                                                                                      ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(2.0),
                                              child: Icon(Icons.star,size: 12,
                                                                                      color:AppColors.goldColor ,
                                                                                      ),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(2.0),
                                              child: Icon(Icons.star,size: 12,
                                                                                      color:AppColors.goldColor ,
                                                                                      ),
                                            ),Padding(
                                              padding: const EdgeInsets.all(2.0),
                                              child: Icon(Icons.star,size: 12,
                                                                                      color:AppColors.goldColor ,
                                                                                      ),
                                            )
                                            ],
                                          ),
                                        )
                                      ],
                                    ),
                                    CustomZisedBoxHeight(heightCustom: 5),
                                     
                                    Text(controller.reviewsList[index]["des"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      color: AppColors.blackColor2,
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      
                      
                                    ),
                                    softWrap: true,
                                  overflow: TextOverflow.clip,),
                                  CustomZisedBoxHeight(heightCustom: 8),

                                  Text(controller.reviewsList[index]["time"],style: Theme.of(context).textTheme.bodyMedium!.copyWith(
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
          )
          

        ],
      ),
    )
    );
  }
}

