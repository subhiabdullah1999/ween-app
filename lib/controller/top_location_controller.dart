import 'package:get/get.dart';
import 'package:ween/core/constans/appNameRouts.dart';

abstract class TopLocationController extends GetxController {
   goToBack();
  updateApp();
  goToLocationDetailScreen();
}

class TopLocationControllerImp extends TopLocationController{

    bool isFavorit  = false;
    int indexItemTopLocation =0 ;

  final List<Map<String, dynamic>> topLocation = [
    {'name': 'Bali', 'image': 'assets/images/201.jpg'},
    {'name': 'Jakarta', 'image': 'assets/images/202.jpg'},
    {'name': 'Yogyakarta schools', 'image': 'assets/images/203.jpg'},
    {'name': 'Jakarta', 'image': 'assets/images/204.jpg'},
    {'name': 'Yogyakarta', 'image': 'assets/images/205.jpg'},
    {'name': 'Jakarta', 'image': 'assets/images/202.jpg'},
    {'name': 'Yogyakarta schools', 'image': 'assets/images/203.jpg'},
    


  ];

   isvaforite(){
     if(isFavorit==false){
                          isFavorit=true;
                        }else{
                          isFavorit=false;
                        }
  }
  @override
  goToBack() {
    Get.back();
  }

  @override
  updateApp() {
update();
  }
  
  @override
  goToLocationDetailScreen() {
    Get.toNamed(AppRoutsName.locationDetaile);
  }

}