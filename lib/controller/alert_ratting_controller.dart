import 'package:get/get_state_manager/get_state_manager.dart';

abstract class AlertRattingController extends GetxController {

}

class AlertRattingControllerImp extends AlertRattingController{
     bool isRatt= false;
     int index =0;
     List<bool> starStates = List.generate(5, (index) => false);
     int? currentRating ;
     

     isReating(){
      if( isRatt== false){
                      isRatt= true;
                    }else{
                      isRatt= false;
                    }
     }

     updateApp(){
      update();
     }

     @override
  isSelsctedRate(int index) {
   starStates[index] = !starStates[index];
    update();

    
  }

}