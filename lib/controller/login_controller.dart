import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/core/constans/appNameRouts.dart';
import 'package:ween/core/services/services.dart';

abstract class LoginController extends GetxController {
  goToSignUpScreen();
  goToResetPassword();
  goToHomeScreen();
}

class LoginControllerImp extends LoginController{
   late TextEditingController phonenumber;
  MyServices myServices = Get.find();
   
    @override
    bool isShowwPassword = true;
  showPassword() {
    isShowwPassword = isShowwPassword == false ? true : false;
    update();
  }

   Future<void> _showSafeSnackbar({
  required String title,
  required String message,
  Duration duration = const Duration(seconds: 2),
  EdgeInsetsGeometry? padding,
}) async {
  try {
    // إغلاق أي snackbar مفتوح بطريقة آمنة
    if (Get.isSnackbarOpen) {
      await Get.closeCurrentSnackbar();
      await Future.delayed(const Duration(milliseconds: 300));
    }
    
    // عرض الـ Snackbar الجديد
    await Get.rawSnackbar(
      title: title,
      message: message,
      duration: duration,
      animationDuration: const Duration(milliseconds: 500),
      backgroundColor: AppColors.bluacc,
      borderColor: AppColors.primColor,
      snackPosition: SnackPosition.TOP,
      padding:  EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      borderWidth: 2,
      margin: EdgeInsets.symmetric(horizontal: 20),
      borderRadius: 20,
      isDismissible: true,
    );
  } catch (e) {
    debugPrint('Error showing snackbar: $e');
  }
}

    showSnacBarRegister() {
  _showSafeSnackbar(
    title: "لطفا",
    message: "يرجى استكمال تفاصيل الحساب",
    padding: EdgeInsets.symmetric(horizontal: 100, vertical: 50),
    duration: Duration(seconds: 2)
  );
}

   @override
  void onInit() {
    phonenumber = TextEditingController();
    myServices.sharedPreferences.setString("roletype", "1");
    

    super.onInit();
  }
  
  @override
  goToVeryficationCode() {
    Get.toNamed(AppRoutsName.confirmCode);
  }
  
  @override
  goToSignUpScreen() {
Get.toNamed(AppRoutsName.signUp);
  }
  
  @override
  goToResetPassword() {
Get.toNamed(AppRoutsName.resetPassword);
  }
  
  @override
  goToHomeScreen() {
    Get.offAllNamed(AppRoutsName.home);
  }

}