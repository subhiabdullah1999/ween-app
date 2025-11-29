import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/core/services/services.dart';
import 'package:ween/view/widghets/custom_alert_done.dart';
import 'package:ween/view/widghets/custom_sized_box_height.dart';

abstract class BecomeProviderController extends GetxController {
  goBack();
  showDialogDone();
}

class BecomeProviderControllerImp extends BecomeProviderController{

   late TextEditingController phonenumber;
  MyServices myServices = Get.find();
  @override
  goBack() {
    Get.back();
   
  }

  
     @override
  void onInit() {
    phonenumber = TextEditingController();
    myServices.sharedPreferences.setString("roletype", "1");
    

    super.onInit();
  }
  
 @override
showDialogDone() {
  Get.dialog(
    AlertDone(),
  );
}
  
}

