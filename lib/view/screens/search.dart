import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/instance_manager.dart';
import 'package:ween/controller/search_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';
import 'package:ween/view/widghets/search_appbar.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SearchControllerImp());
    return GetBuilder<SearchControllerImp>(builder: (controller) => Scaffold(
      backgroundColor: AppColors.whiteColor5,
      appBar: AppBar(
        leading:  IconButton(
                  onPressed: () {
                    controller.goToBack();
                  }, 
                  icon: Icon(Icons.arrow_back, size: 20, color: AppColors.blackColors12),
                ),
                title:  SearchAppbar(onlyRead: false, width: 288, height: 44),
                backgroundColor: Colors.white,

      ),
      body: SizedBox(
        // padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
        child: ListView(
          
          children: [
            Row(children: [
             
             
            ],),
            Container(
               color: AppColors.whiteColor,
              child: CustomZisedBoxHeight(heightCustom: 20)),
            Container(
               color: AppColors.whiteColor,
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Padding(
                padding: const EdgeInsets.only(left: 10),
                child: Text(
                  "Popular Searches",
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.blackColors11,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Container(
               color: AppColors.whiteColor,
              child: CustomZisedBoxHeight(heightCustom: 20)),
            Container( color: AppColors.whiteColor,
            padding: EdgeInsets.only(left: 10,right: 10,bottom: 15),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: SingleChildScrollView( // لإضافة إمكانية التمرير إذا تجاوزت العناصر المساحة
                  child: Wrap(
                    spacing: 10, // المسافة الأفقية بين العناصر
                    runSpacing: 10, // المسافة العمودية بين العناصر
                    children: List.generate(
                      controller.nameSearch.length,
                      (index) => InkWell(
                        onTap: () {},
                        child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: AppColors.gry2),
              ),
              child: Text(
                controller.nameSearch[index],
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: AppColors.blackColors11,
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            CustomZisedBoxHeight(heightCustom: 10),
            Container( color: AppColors.whiteColor,
            padding: EdgeInsets.all(10),
            child:  Column(
              children: [
                Row(
                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                   Text(
                         'Top Services Provider ',
                         style: Theme.of(context)
                 .textTheme
                 .titleLarge!
                 .copyWith(fontSize: 18, fontWeight: FontWeight.w700,
                 color: AppColors.blackColor2
                 ),
                   ),
                   InkWell(
                         onTap: () {
                           // Navigate to all categories page
                         },
                         child: Text(
                           "view all",
                           style: Theme.of(context)
                   .textTheme
                   .bodyMedium!
                   .copyWith(fontSize: 12, fontWeight: FontWeight.w600,
                   color: AppColors.primaryColor
                   ),
                         ),
                   ),
                           ],
                         ),
                         const SizedBox(height: 10.0),
      SizedBox(
        height: 100, 
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: controller.stories.length,
          itemBuilder: (context,index){
            return
            Column(children: [
              Padding(
                padding: const EdgeInsets.only(left: 2,top: 5,right: 6,bottom: 6),
                child: InkWell(
                  onTap: (){
                    controller.indexItemServices=index;
                  },
                  child: ClipRRect(
                    
                   
                  borderRadius: BorderRadius.circular(38),
                  
                    
                    child: Image.asset(controller.stories[index]["image"],
                    fit: BoxFit.cover,
                     width: 56,
                    height: 56,
                    ),
                  ),
                ),
              ),
              Text(controller.stories[index]["name"],
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: AppColors.blackColor2,
                fontSize: 12,
                fontWeight: FontWeight.w400
              ),
              )
              
            ],)
            ;

        })
      ),

              ],
            ),
      
      
            ),
      CustomZisedBoxHeight(heightCustom: 10),
        Container( color: AppColors.whiteColor,
            padding: EdgeInsets.all(10),
            child:  Column(
              children: [
                Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
               Text(
         'Top Locations',
         style: Theme.of(context)
             .textTheme
             .titleLarge!
             .copyWith(fontSize: 16, fontWeight: FontWeight.w600,
             color: AppColors.blackColor2
             ),
               ),
               InkWell(
         onTap: () {
           controller.goToTopLocationScreen();
         },
         child: Text(
           "view all",
           style: Theme.of(context)
               .textTheme
               .bodyMedium!
               .copyWith(fontSize: 12, fontWeight: FontWeight.w600,
               color: AppColors.primaryColor
               ),
         ),
               ),
           ],
         ),
         CustomZisedBoxHeight(heightCustom: 10),
         SizedBox(
          height: 60,
           child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.topLocation.length,
            itemBuilder: (context,index){
            return InkWell(
              onTap: (){
                controller.indexItemTopLocation=index;
              },
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 4),
                padding: EdgeInsets.only(right:16,left: 8,top: 8,bottom: 8),
                decoration:BoxDecoration(
                  color: AppColors.whiteColor8,
                  borderRadius: BorderRadius.circular(50)
                ) ,
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.asset(controller.topLocation[index]["image"],
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: 5,),
                    Text(
           controller.topLocation[index]["name"],
           style: Theme.of(context)
               .textTheme
               .bodyMedium!
               .copyWith(fontSize: 10, fontWeight: FontWeight.w500,
               color: AppColors.blackColor2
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
            CustomZisedBoxHeight(heightCustom: 40)


          ],
        ),
      ),
    ));
  }
}