import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/core/constans/appNameRouts.dart';

abstract class OnboardingFlowController extends GetxController {

  goToSignUpScreen();
}

class OnboardingFlowControllerImp extends OnboardingFlowController {
  final PageController pageController = PageController();

  // متغير لتخزين الفهرس الحالي
  RxInt currentPageIndex = 0.obs; // استخدم RxInt لجعلها قابلة للمراقبة بواسطة GetX

  @override
  void onInit() {
    super.onInit();
    // إضافة مستمع لـ pageController
    pageController.addListener(() {
      if (pageController.page != null) {
        // تحديث قيمة الفهرس الحالي عند تغير الصفحة
        currentPageIndex.value = pageController.page!.round();
        print("****************************************");
        print("الفهرس الحالي للصفحة: ${currentPageIndex.value}");
        print("****************************************");
        update(); // لتحديث الواجهة إذا كنت تستخدم GetBuilder
      }
    });
  }

  @override
  void onClose() {
    pageController.dispose(); 
    super.onClose();
  }

  void updateApp() {
    update();
  }

  void goToNextPage() {
    
    if (currentPageIndex.value < 2) { // إذا لم تكن الصفحة الأخيرة (لدينا 3 صفحات: 0, 1, 2)
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
     
    } else {
      finishOnboarding(); // إذا كانت الصفحة الأخيرة، انتقل إلى التطبيق الرئيسي
    }
  }

  void finishOnboarding() {
    goToSignUpScreen();
  }
  
  @override
  goToSignUpScreen() {
    Get.offAllNamed(AppRoutsName.login);
  }
}