import 'package:get/get.dart';
import 'package:ween/core/constans/appNameRouts.dart';

abstract class StoresController extends GetxController {
  goToNotificationsScreen();
  goToStorDetailesController(String nameStore);
}

class StoresControllerImp extends StoresController{
  int indexeStoresItem =0;

   List<Map<String,dynamic>>  stores = [
    {
      "image":"assets/images/601.jpg",
      "name":"Clothes",
      "number":"500 shops"
    },
    {
      "image":"assets/images/602.jpg",
      "name":"Electronics",
      "number":"200 shops"
    },
      {
      "image":"assets/images/603.jpg",
      "name":"Restaurants",
      "number":"100 shops"
    },
      {
      "image":"assets/images/604.jpg",
      "name":"Cafes",
      "number":"300 shops"
    },
     {
      "image":"assets/images/605.jpg",
      "name":"Household appliances",
      "number":"300 shops"
    },
     {
      "image":"assets/images/606.jpg",
      "name":"Furniture",
      "number":"300 shops"
    },
     {
      "image":"assets/images/601.jpg",
      "name":"Clothes",
      "number":"300 shops"
    },
    {
      "image":"assets/images/602.jpg",
      "name":"Electronics",
      "number":"300 shops"
    },
    
  ];

   @override
  goToNotificationsScreen() {
Get.toNamed(AppRoutsName.notifications);
  }
  
  @override
  goToStorDetailesController(String nameStore) {
    Get.toNamed(AppRoutsName.storeDetailes, arguments: {"nameStore":nameStore});
  }
}