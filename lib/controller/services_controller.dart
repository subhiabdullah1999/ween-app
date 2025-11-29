import 'package:get/get.dart';
import 'package:ween/core/constans/appNameRouts.dart';

abstract class ServicesController extends GetxController {
  goToNotificationsScreen();
 
}

class ServicesControllerImp extends ServicesController{
   int indexServicesItem =0;


   List<Map<String,dynamic>> servsices = [
    {'name': 'Doctors', 'image': 'assets/images/91.jpg'},
    {'name': 'Lawyers', 'image': 'assets/images/92.jpg'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    {'name': 'Barbers', 'image': 'assets/images/94.jpg'},
    {'name': 'Electrical', 'image': 'assets/images/95.png'},
    {'name': 'Lawyers', 'image': 'assets/images/92.jpg'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    {'name': 'Lawyers', 'image': 'assets/images/92.jpg'},
    {'name': 'Doctors', 'image': 'assets/images/91.jpg'},
    {'name': 'Lawyers', 'image': 'assets/images/92.jpg'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    {'name': 'Doctors', 'image': 'assets/images/91.jpg'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    {'name': 'Lawyers', 'image': 'assets/images/92.jpg'},
    {'name': 'Lawyers', 'image': 'assets/images/92.jpg'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    


  ];
  
 
 @override
goToServiceDetailes(String nameService) {
  Get.toNamed(AppRoutsName.serviceDetailes, arguments: {
    "nameService": nameService
  });
}

 @override
  goToNotificationsScreen() {
Get.toNamed(AppRoutsName.notifications);
  }
}