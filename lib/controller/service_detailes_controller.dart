import 'package:get/get.dart';
import 'package:ween/core/constans/appNameRouts.dart';

abstract class ServiceDetailesController extends GetxController {
  goToBack();
  updateApp();
}

class ServiceDetailesControllerImp extends ServiceDetailesController{
  late String nameService;
  int indexItemDetailesServices =0 ;
   bool isFavorit  = false;
   final List<Map<String, dynamic>> detailesServicesList = [
    {'name': 'Dr. Maria Jordani', 'image': 'assets/images/0101.jpg',"rate":"4.9", "desc":"Specialist Dentist"},
     {'name': 'Dr. Marco Polo', 'image': 'assets/images/0102.jpg',"rate":"3.9", "desc":"Specialist Cardiology"},
     {'name': 'Dr. Maria Jordani', 'image': 'assets/images/0103.jpg',"rate":"4.9", "desc":"Specialist Dentist"},
     {'name': 'Dr. Marco Polo', 'image': 'assets/images/0104.jpg',"rate":"3.9", "desc":"Specialist Cardiology"},
     {'name': 'Dr. Maria Jordani', 'image': 'assets/images/0105.jpg',"rate":"3.9", "desc":"Specialist Cardiology"},
     {'name': 'Dr. Marco Polo', 'image': 'assets/images/0106.png',"rate":"3.9", "desc":"Specialist Cardiology"},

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
goToServiceDetailes(String nameServicePerson, String imagePersonService,String rate ) {
  Get.toNamed(AppRoutsName.servicePersonalDetailes, arguments: {
    "nameService": nameServicePerson,
    "imagePersonService":imagePersonService,
    "rate":rate
  });
}

@override
void onInit() {
  super.onInit();
  final arguments = Get.arguments;
  if (arguments != null && arguments is Map && arguments.containsKey("nameService")) {
    nameService = arguments["nameService"];
  } else {
    print("Arguments are null or don't contain nameService");
    nameService = "Default Service"; // قيمة افتراضية
  }
}
}