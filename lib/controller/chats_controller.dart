import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:ween/core/constans/appNameRouts.dart';

abstract class ChatsController extends GetxController {
   goToBack();
  updateApp();
  goToChatScreen(String name,String image, String des);
}

class ChatsControllerImp extends ChatsController{

    final List<Map<String, dynamic>> chatsList = [
    {'name': 'Alex Linderson', 'image': 'assets/images/041.png',"des":"How are you today? "},
     {'name': 'Team Align', 'image': 'assets/images/042.png',"des":"Don’t miss to attend the meeting."},
     {'name': 'Sabila Sayma', 'image': 'assets/images/043.png', "des":"How are you today?"},
     {'name': 'John Borino', 'image': 'assets/images/044.png', "des":"Have a good day 🌸"},
     {'name': 'Angel Dayna', 'image': 'assets/images/045.png', "des":"How are you today?"},
     {'name': 'Sara Ibrahim', 'image': 'assets/images/046.png',"des":"How are you today?"},
      {'name': 'Team Align', 'image': 'assets/images/047.png',"des":"How are you today?"},
       {'name': 'Sabila Sayma', 'image': 'assets/images/048.png',"des":"How are you today?"}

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
  goToChatScreen( name,  image, des) {
   Get.toNamed(AppRoutsName.chatScreen,arguments: {
    "name":name,
    "image":image,
    "des":des
   });
  }

}