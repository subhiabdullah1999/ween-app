import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:ween/core/constans/appNameRouts.dart';

abstract class ExploreController extends GetxController {
  goToNotificationsScreen();
}
class ExploreControllerImp extends ExploreController{
  int indexExploreItem =0;

   List<Map<String,dynamic>>  explore = [
    {
      "image":"assets/images/401.jpg",
      "name":"Gardens and parks",
      "number":"500 hotels"
    },
    {
      "image":"assets/images/402.jpg",
      "name":"Resorts",
      "number":"200 resorts"
    },
      {
      "image":"assets/images/403.jpg",
      "name":"Mosques",
      "number":"100 restaurants"
    },
      {
      "image":"assets/images/404.jpg",
      "name":"Amusement parks",
      "number":"300 landmarks"
    },
     {
      "image":"assets/images/405.jpg",
      "name":"Natural landmarks",
      "number":"300 landmarks"
    },
     {
      "image":"assets/images/406.jpg",
      "name":"Archaeological landmarks",
      "number":"300 landmarks"
    },
     {
      "image":"assets/images/405.jpg",
      "name":"Natural landmarks",
      "number":"300 landmarks"
    },
    {
      "image":"assets/images/404.jpg",
      "name":"Amusement parks",
      "number":"300 landmarks"
    },
    
  ];

   @override
  goToNotificationsScreen() {
Get.toNamed(AppRoutsName.notifications);
  }
}