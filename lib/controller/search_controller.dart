import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:ween/core/constans/appNameRouts.dart';

abstract class SearchController extends GetxController {


    goToBack();
  updateApp();
   goToTopLocationScreen();
}

class SearchControllerImp extends SearchController{
  int indexItemServices =0 ;
  int indexItemTopLocation =0 ;
  List <String> nameSearch=["Restaurants in damascus","Cafes with party","Electrical Help","Resorts in tartous","Natural landmarks in syria","Dentist near me","Laundry Service"];


  final List<Map<String, dynamic>> stories = [
    {'name': 'Doctors', 'image': 'assets/images/91.jpg'},
    {'name': 'Lawyers', 'image': 'assets/images/92.jpg'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    {'name': 'Barbers', 'image': 'assets/images/94.jpg'},
    {'name': 'Electrical', 'image': 'assets/images/95.png'},
    {'name': 'Lawyers', 'image': 'assets/images/92.jpg'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    


  ];

   final List<Map<String, dynamic>> topLocation = [
    {'name': 'Bali', 'image': 'assets/images/201.jpg'},
    {'name': 'Jakarta', 'image': 'assets/images/202.jpg'},
    {'name': 'Yogyakarta schools', 'image': 'assets/images/203.jpg'},
    {'name': 'Jakarta', 'image': 'assets/images/204.jpg'},
    {'name': 'Yogyakarta', 'image': 'assets/images/205.jpg'},
    {'name': 'Jakarta', 'image': 'assets/images/202.jpg'},
    {'name': 'Yogyakarta schools', 'image': 'assets/images/203.jpg'},
    


  ];

    @override
  goToBack() {
    Get.back();
  }

  @override
  updateApp() {
update();
  }

    @override
  goToTopLocationScreen() {
   Get.toNamed(AppRoutsName.topLocation);
  }

}