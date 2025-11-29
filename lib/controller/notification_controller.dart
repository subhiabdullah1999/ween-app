import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

abstract class NotificationController extends GetxController {
   goToBack();
  updateApp();

}

class NotificationControllerImp extends NotificationController{

  final List<Map<String, dynamic>> notificationsList = [
    {'name': 'Emmett Perry', 'image': 'assets/images/051.jpg',"rate":"4.9", "time":"8 Days ago","des":"Just messaged you. Check the message in message tab."},
     {'name': 'Geraldo', 'image': 'assets/images/052.jpg',"rate":"3.9", "time":"12 Days ago","des":"Just giving 5 Star review on your listing Fairview Apartment"},
     {'name': 'Walter Lindsey', 'image': 'assets/images/053.jpg',"rate":"3.9", "time":"8 Days ago","des":"Just add a new place in Gardens and parks category"},
     {'name': 'Velma Cole', 'image': 'assets/images/054.jpg',"rate":"3.9", "time":"8 Days ago","des":"Just favorited your listing Schoolview House"},
     

  ];

     @override
  goToBack() {
    Get.back();
  }

  @override
  updateApp() {
update();
  }
}