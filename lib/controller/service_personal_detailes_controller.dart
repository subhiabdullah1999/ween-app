import 'package:get/get.dart';
import 'package:ween/core/constans/appNameRouts.dart';

abstract class ServicePersonalDetailesController extends GetxController {
    goToBack();
  updateApp();
  goToAllREviwesScreen();
  goToChatsScreen();

}

class ServicePersonalDetailesControllerImp extends ServicePersonalDetailesController{
   late String nameService;
    late String imageService;
    late String rate;

    bool isFavorit  = false;
   
   List <String> galleryList = ["assets/images/020.jpg",
   "assets/images/021.jpg","assets/images/022.jpg","assets/images/023.jpg",
   "assets/images/024.jpg","assets/images/025.jpg","assets/images/026.jpg",
   "assets/images/027.jpg","assets/images/028.jpg",
   
   ];

   @override
  goToBack() {
    Get.back();
  }

  @override
  updateApp() {
update();
  }

   isvaforite(){
     if(isFavorit==false){
                          isFavorit=true;
                        }else{
                          isFavorit=false;
                        }
  }

  @override
void onInit() {
  super.onInit();
  final arguments = Get.arguments;
  if (arguments != null && arguments is Map && arguments.containsKey("nameService")) {
    nameService = arguments["nameService"];
    imageService = arguments["imagePersonService"];
    rate = arguments["rate"];

    print("||||||||||||||||||||||||||||||||||||||");
    print(nameService);
    print(imageService);
    print("||||||||||||||||||||||||||||||||||||||");


  } else {
    print("Arguments are null or don't contain nameService");
    nameService = "Default Service"; // قيمة افتراضية
  }
}

  @override
  goToAllREviwesScreen() {
   Get.toNamed(AppRoutsName.allreviews);
  }
  
  @override
  goToChatsScreen() {
     
     Get.toNamed(AppRoutsName.chats);
  }
}