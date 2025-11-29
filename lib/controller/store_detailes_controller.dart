import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

abstract class StoreDetailesController extends GetxController {
     goToBack();
  updateApp();

}

class StoreDetailesControllerImp extends StoreDetailesController{
  late String nameStore;
  int indexItem =0 ;
  bool isFavorit  = false;

   List <String> categories = ["All","Men's Fashion","Women's Fashion","Children's clothing","Children's clothing"
  ];

   final List<Map<String, dynamic>> storeDetailesList = [
    {'name': 'Belle Store', 'image': 'assets/images/071.jpg', 'imageStore': 'assets/images/081.png',"rate":"4.9", "loc":"Jakarta, Indonesia"},
     {'name': 'The North Store', 'image': 'assets/images/072.jpg','imageStore': 'assets/images/082.png',"rate":"3.9", "loc":"Jakarta, Indonesia"},
     {'name': 'Ikea Store', 'image': 'assets/images/073.jpg','imageStore': 'assets/images/083.png',"rate":"4.9", "loc":"Jakarta, Indonesia"},
     {'name': 'Belle Store', 'image': 'assets/images/071.jpg','imageStore': 'assets/images/081.png',"rate":"3.9", "loc":"Jakarta, Indonesia"},
     {'name': 'The North Store', 'image': 'assets/images/072.jpg','imageStore': 'assets/images/082.png',"rate":"3.9", "loc":"Jakarta, Indonesia"},
     {'name': 'The North Store', 'image': 'assets/images/073.jpg','imageStore': 'assets/images/083.png',"rate":"3.9", "loc":"Jakarta, Indonesia"},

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
  void onInit() {
    nameStore = Get.arguments["nameStore"];
    super.onInit();
  }

}