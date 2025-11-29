import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:ween/controller/home_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/core/functions/alertdialogexitapp.dart';
import 'package:ween/view/screens/home_screen.dart';
import 'package:ween/view/widghets/custombutomabb.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeControllerImp());
    return GetBuilder<HomeControllerImp>(
      builder: (controller) => Scaffold(
        resizeToAvoidBottomInset: false,
        floatingActionButton: RawMaterialButton(
          splashColor: Colors.transparent, // إزالة لون الـ splash
highlightColor: Colors.transparent,
  onPressed: () {
   controller.curentpage=-1;
   controller.updateapp();
  },
  fillColor: AppColors.whiteColor,
  shape: CircleBorder(),
  // elevation: 4,
  constraints: BoxConstraints.tightFor(width: 65, height: 65),
  child:
  SvgPicture.asset(
  'assets/icons/iconHome.svg',
  width: 25,
  height: 25,
  colorFilter: const ColorFilter.mode(
    AppColors.primaryColor, // اللون المأخوذ من SVG
    BlendMode.srcIn,
  ),
)
),
         floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: Container(
  height: kBottomNavigationBarHeight, // ارتفاع ثابت مثل الـ BottomNavigationBar الأصلي
  decoration: BoxDecoration(
    color: Colors.white, // لون الخلفية
    border: Border(top: BorderSide(color: Colors.grey.shade200)), // حد علوي اختياري
  ),
  child: Row(
    children: [
      // العنصر الأول (Explore)
      Expanded(
        child: InkWell(
          onTap: () => controller.changePages(0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                "assets/icons/iconExplor.svg",
                color: controller.curentpage == 0 ? AppColors.primaryColor : AppColors.gry6,
                height: 20,
                width: 20,
              ),
              const SizedBox(height: 4),
              Text(
                "Explore",
                style: TextStyle(
                  color: controller.curentpage == 0 ? AppColors.primaryColor : AppColors.gry6,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),

      // العنصر الثاني (Services) - مع تقليل المسافة عن الأول
      Expanded(
        child: InkWell(
          onTap: () => controller.changePages(1),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                "assets/icons/iconServices.svg",
                color: controller.curentpage == 1 ? AppColors.primaryColor : AppColors.gry6,
                height: 20,
                width: 20,
              ),
              const SizedBox(height: 4),
              Text(
                "Services",
                style: TextStyle(
                  color: controller.curentpage == 1 ? AppColors.primaryColor : AppColors.gry6,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),

      // مساحة فارغة في المنتصف للـ FloatingActionButton
      const SizedBox(width: 40), // يمكن تعديل القيمة حسب الحاجة

      // العنصر الثالث (Stores)
      Expanded(
        child: InkWell(
          onTap: () => controller.changePages(2),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                "assets/icons/iconStores.svg",
                color: controller.curentpage == 2 ? AppColors.primaryColor : AppColors.gry6,
                height: 20,
                width: 20,
              ),
              const SizedBox(height: 4),
              Text(
                "Stores",
                style: TextStyle(
                  color: controller.curentpage == 2 ? AppColors.primaryColor : AppColors.gry6,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),

      // العنصر الرابع (Profile) - مع تقليل المسافة عن الثالث
      Expanded(
        child: InkWell(
          onTap: () => controller.changePages(3),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                "assets/icons/iconProfile.svg",
                color: controller.curentpage == 3 ? AppColors.primaryColor : AppColors.gry6,
                height: 20,
                width: 20,
              ),
              const SizedBox(height: 4),
              Text(
                "Profile",
                style: TextStyle(
                  color: controller.curentpage == 3 ? AppColors.primaryColor : AppColors.gry6,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  ),
),
        body: WillPopScope(
            child:controller.curentpage==-1?HomeScreen(): controller.listPages.elementAt(controller.curentpage+1),
            onWillPop: alertDialogExitApp),
      ),
    );
  }

 
}