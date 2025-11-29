import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/instance_manager.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:ween/controller/store_detailes_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';

class StoreDetailes extends StatelessWidget {
  const StoreDetailes({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(StoreDetailesControllerImp());
    return GetBuilder<StoreDetailesControllerImp>(builder: (controller) =>
      Scaffold(
        backgroundColor: AppColors.whiteColor,
        appBar: AppBar(
          backgroundColor: AppColors.whiteColor,
          leading: IconButton(
            onPressed: () {
              controller.goToBack();
            }, 
            icon: Icon(
              Icons.arrow_back,
              size: 20,
              color: AppColors.blackColors12,
            ),
          ),
          title: Text(
            controller.nameStore,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: AppColors.blackColors11,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [
            IconButton(
              onPressed: (){}, 
              icon: SvgPicture.asset(
                "assets/icons/filtericon.svg",
                color: AppColors.primaryColor,
                width: 18,
                height: 16,
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 15),
          child: Column(
            children: [
              SizedBox(
                height: 37,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.categories.length,
                  itemBuilder: (context, index) {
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
                            controller.categories[index],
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
                  },
                ),
              ),
              CustomZisedBoxHeight(heightCustom: 15),
              ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: controller.storeDetailesList.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.all(5),
                    height: 215,
                    padding: EdgeInsets.only(
                      top: 8,
                      bottom: 16,
                      left: 8,
                      right: 8,
                    ),
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      color: AppColors.whiteColor8,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          child: Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Image.asset(
                                  controller.storeDetailesList[index]["image"],
                                  fit: BoxFit.cover,
                                  width: 311,
                                  height: 150,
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
                            ],
                          ),
                        ),
                        CustomZisedBoxHeight(heightCustom: 5),
                        Row(children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundImage: AssetImage(controller.storeDetailesList[index]["imageStore"]),
                          ),
                          SizedBox(width: 5,),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
            controller.storeDetailesList[index]["name"],
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: AppColors.blackColors11,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          Row(
                             children: [
                              Icon(Icons.star,size: 9,color: AppColors.goldColor,),
                              CustomZisedBoxHeight(heightCustom: 2),
                               Text(
                                          controller.storeDetailesList[index]["rate"],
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
                                          controller.storeDetailesList[index]["loc"],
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
                            ],
                          )
                        ],)
                      ],
                    ),
                  );
                },
              ),
              CustomZisedBoxHeight(heightCustom: 20),
            ],
          ),
        ),
      ),
    );
  }
}