import 'package:get/get.dart';
import 'package:ween/view/widghets/custom_alert_done.dart';
import 'package:ween/view/widghets/custom_alert_reatting.dart';

abstract class AllreviewsController extends GetxController {
    goToBack();
  updateApp();
}


class AllreviewsControllerImp extends AllreviewsController{
   @override
  goToBack() {
    Get.back();
  }

  @override
  updateApp() {
update();
  }

  final List<Map<String, dynamic>> reviewsList = [
    {'name': 'Kurt Mullins', 'image': 'assets/images/031.jpg',"rate":"4.9", "time":"8 Days ago","des":"Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. "},
     {'name': 'Kay Swanson', 'image': 'assets/images/032.png',"rate":"3.9", "time":"12 Days ago","des":"Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperia. "},
     {'name': 'Kurt Mullins', 'image': 'assets/images/033.png',"rate":"4.9", "time":"8 Days ago","des":"Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. "},
     {'name': 'Kurt Mullins', 'image': 'assets/images/034.png',"rate":"3.9", "time":"8 Days ago","des":"Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. "},
     {'name': 'Kurt Mullins', 'image': 'assets/images/032.png',"rate":"3.9", "time":"8 Days ago","des":"Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. "},
     {'name': 'Kurt Mullins', 'image': 'assets/images/033.png',"rate":"3.9", "time":"S8 Days ago","des":"Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. "},

  ];


   @override
showDialogDone() {
  Get.dialog(
    CustomAlertReatting(),
  );
}

}