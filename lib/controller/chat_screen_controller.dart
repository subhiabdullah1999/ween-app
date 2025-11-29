import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:ween/core/constans/appNameRouts.dart';

abstract class ChatScreenController extends GetxController {
     goToBack();
  updateApp();
  goToTopLocationScreen();

}

class ChatScreenControllerImp extends ChatScreenController{
  late String name;
  late String image;
  late String des;

   @override
  goToBack() {
    Get.back();
  }

  @override
  updateApp() {
update();
  }

  @override
  void onInit() {
    
    super.onInit();
     name = Get.arguments["name"];
    image = Get.arguments["image"];
    des = Get.arguments["des"];

  }
  
  @override
  goToTopLocationScreen() {
   Get.toNamed(AppRoutsName.topLocation);
  }

}