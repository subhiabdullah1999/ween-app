import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';
import 'package:ween/controller/home_screen_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';
import 'package:ween/view/widghets/icon_chat_and_notification.dart';
import 'package:ween/view/widghets/search_appbar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
   HomeScreenControllerImp controller= Get.put(HomeScreenControllerImp());
    return Scaffold(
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
      body:GetBuilder<HomeScreenControllerImp>(builder: (controller)=>
      Container(
        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text("Hey,",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.blackColor2,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.03
                  ),),
                   Text(" Jonathan!",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.primaryColor,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.03
                  ),),
                ],
              ),
              CustomZisedBoxHeight(heightCustom: 4),
              Text("Let's start exploring ...",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: AppColors.blackColor2,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.03
                  ),),
              CustomZisedBoxHeight(heightCustom: 10),

              SearchAppbar(
                width: 327,
                height: 45,
                onlyRead: true,onTap: (){
                controller.goToSearchScreen();
              },),
              CustomZisedBoxHeight(heightCustom: 10),
            SizedBox(
  height: 37,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: controller.categories.length,
    itemBuilder: (context, index) {
      // العنصر الأول (بدون أيقونة)
      if (index == 0) {
        return InkWell(
          onTap: () {
            controller.indexItem = index;
            controller.updateApp();
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 24), 
            margin: EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: controller.indexItem == index
                  ? AppColors.goldColor
                  : AppColors.gry11.withOpacity(0.8),
            ),
            child: Center( 
              child: Text(
                controller.categories[index]["name"],
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: controller.indexItem == index
                      ? AppColors.whiteColor
                      : AppColors.blackColor2,
                  fontSize: 12,
                  fontWeight: controller.indexItem == index
                      ? FontWeight.w800
                      : FontWeight.w400,
                ),
              ),
            ),
          ),
        );
      }
      
      // بقية العناصر (بأيقونة)
      return InkWell(
        onTap: () {
          controller.indexItem = index;
          controller.updateApp();
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24),
          margin: EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: controller.indexItem == index
                ? AppColors.goldColor
                : AppColors.gry11.withOpacity(0.8),
          ),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min, 
              children: [
                if (controller.categories[index]["icon"] != null)
                  Icon(
                    controller.categories[index]["icon"],
                    size: 15,
                    color: controller.indexItem == index
                ? AppColors.whiteColor
                : AppColors.goldColor,
                  ),
                SizedBox(width: 3),
                Text(
                  controller.categories[index]["name"],
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: controller.indexItem == index
                        ? AppColors.whiteColor
                        : AppColors.blackColor2,
                    fontSize: 12,
                    fontWeight: controller.indexItem == index
                        ? FontWeight.w800
                        : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  ),
),
CustomZisedBoxHeight(heightCustom: 10),
SizedBox(
  height: 165,
  child: ListView.builder(
    scrollDirection:Axis.horizontal,
    itemCount: controller.cat.length,
    itemBuilder: (context,index){
    return InkWell(
      onTap: (){},
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Stack(
          children: [
            ClipRRect(
             
              borderRadius:BorderRadius.circular(20),
              child:Image.asset(controller.cat[index]["image"],
              fit: BoxFit.cover,
              width: 270,
              height: 160,
              ) ,
            ),
              Positioned(
        left: 20,
        top: 15,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(controller.cat[index]["name"],
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: AppColors.whiteColor,
              fontSize: 19
            ),
            ),
            CustomZisedBoxHeight(heightCustom: 4),
             Text(controller.cat[index]["desc"],
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: AppColors.whiteColor,
              fontSize: 10,
              fontWeight: FontWeight.w400
            ),
            ),
          ],
        )),
         Positioned(
          left: 0,
          bottom: 0,
          child: Container(
            width: 93,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withOpacity(0.75),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20),topRight:Radius.circular(20) )
            ),
            child: Icon(Icons.arrow_forward,size: 21,color: AppColors.whiteColor,),
          ))
          ],
        ),
      ),
    ) ;
  }),
),
       CustomZisedBoxHeight(heightCustom: 12),
         Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
               Text(
         'Services provider ',
         style: Theme.of(context)
             .textTheme
             .titleLarge!
             .copyWith(fontSize: 16, fontWeight: FontWeight.w600,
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
                     width: 70,
                    height: 70,
                    ),
                  ),
                ),
              ),
              Text(controller.stories[index]["name"],
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: AppColors.blackColor2,
                fontSize: 12,
                fontWeight: FontWeight.w500
              ),
              )
              
            ],)
            ;

        })
      ),
       CustomZisedBoxHeight(heightCustom: 12),
         Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
               Text(
         'Explore Nearby Hotels',
         style: Theme.of(context)
             .textTheme
             .titleLarge!
             .copyWith(fontSize: 16, fontWeight: FontWeight.w600,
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
         CustomZisedBoxHeight(heightCustom: 10),
         SizedBox(
          height: 235,
           child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.hotels.length,
            itemBuilder: (context,index){
              return  InkWell(
                onTap: (){
                  controller.indexItemHotels =index;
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
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Stack(
                          children: [
                            Image.asset(controller.hotels[index]["image"],
                            width: 144,
                            height: 160,
                            fit: BoxFit.cover,
                            ),

                            Positioned(
                  top: 8,
                  right: 10,
                  child: InkWell(
                    onTap: (){
                      controller.isvaforite();
                      controller.updateApp();
                      
                    },
                    child: Container(
                      width: 25,
                      height: 25,
                      // padding:
                      //     const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color:controller. isFavorit==true?AppColors.redcolor2: AppColors.whiteColor,
                        // borderRadius: BorderRadius.circular(5),
                        shape: BoxShape.circle
                      ),
                      child: Center(
                        child:SvgPicture.asset("assets/icons/heart.svg",
                          color:controller. isFavorit==true?AppColors.whiteColor: AppColors.redcolor2,


                        )
                      ),
                    ),
                  ),
                ),
                           
                          ],
                        ),
                      ),
                      CustomZisedBoxHeight(heightCustom: 6),
                       Padding(
                         padding: const EdgeInsets.only(left: 8),
                         child: Text(
                                    controller.hotels[index]["name"],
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
                                        controller.hotels[index]["rate"],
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
                                        controller.hotels[index]["location"],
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
           CustomZisedBoxHeight(heightCustom: 12),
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
           "explore",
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
          CustomZisedBoxHeight(heightCustom: 12),
                        Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
               Text(
         'Top Rated Places',
         style: Theme.of(context)
             .textTheme
             .titleLarge!
             .copyWith(fontSize: 16, fontWeight: FontWeight.w600,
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
         CustomZisedBoxHeight(heightCustom: 10),
         SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.ratedPlace.length,
            itemBuilder: (context,index){
            return  InkWell(
              onTap: (){
                controller.indexItemRatedPlace=index;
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
                          Image.asset(controller.ratedPlace[index]["image"],
                          width: 310,
                          height: 150,
                          fit: BoxFit.cover,
                          ),
                           Positioned(
                  top: 8,
                  right: 10,
                  child: InkWell(
                    onTap: (){
                      controller.isvaforite();
                      controller.updateApp();
                      
                    },
                    child: Container(
                      width: 25,
                      height: 25,
                      // padding:
                      //     const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color:controller. isFavorit==true?AppColors.redcolor2: AppColors.whiteColor,
                        // borderRadius: BorderRadius.circular(5),
                        shape: BoxShape.circle
                      ),
                      child: Center(
                        child:SvgPicture.asset("assets/icons/heart.svg",
                          color:controller. isFavorit==true?AppColors.whiteColor: AppColors.redcolor2,


                        )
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
                                    controller.ratedPlace[index]["name"],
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
                                        controller.hotels[index]["rate"],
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
                                        controller.hotels[index]["location"],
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
            )
            ;
          }),
         ),

         CustomZisedBoxHeight(heightCustom: 12),
                        Row(
           mainAxisAlignment: MainAxisAlignment.spaceBetween,
           children: [
               Text(
         'Most viewed places',
         style: Theme.of(context)
             .textTheme
             .titleLarge!
             .copyWith(fontSize: 16, fontWeight: FontWeight.w600,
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
         CustomZisedBoxHeight(heightCustom: 10),
          SizedBox(
          height: 235,
           child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.viewedPlaced.length,
            itemBuilder: (context,index){
              return  InkWell(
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
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Stack(
                          children: [
                            Image.asset(controller.viewedPlaced[index]["image"],
                            width: 144,
                            height: 160,
                            fit: BoxFit.cover,
                            ),

                            Positioned(
                  top: 8,
                  right: 10,
                  child: InkWell(
                    onTap: (){
                      controller.isvaforite();
                      controller.updateApp();
                      
                    },
                    child: Container(
                      width: 25,
                      height: 25,
                      // padding:
                      //     const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color:controller. isFavorit==true?AppColors.redcolor2: AppColors.whiteColor,
                        // borderRadius: BorderRadius.circular(5),
                        shape: BoxShape.circle
                      ),
                      child: Center(
                        child:SvgPicture.asset("assets/icons/heart.svg",
                          color:controller. isFavorit==true?AppColors.whiteColor: AppColors.redcolor2,


                        )
                      ),
                    ),
                  ),
                ),
                           
                          ],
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
         
         CustomZisedBoxHeight(heightCustom: 40)
            ],
          ),
        ),
      )
      )
    );
  }

  
}

