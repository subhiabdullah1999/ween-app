import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/core/constans/appNameRouts.dart';
import 'package:ween/core/services/services.dart';
import 'package:ween/view/screens/become_provider.dart';

abstract class ProfileController extends GetxController {
  goToScreens();
  goToNotificationsScreen();
}

class  ProfileControllerImp extends ProfileController{

  int  indexTab= 0 ;
      late TextEditingController phonenumber;
  MyServices myServices = Get.find();
   bool isFavorit  = true;
  int indexItemViewedPlace =0 ;
    List<Widget> screensSettings = [BecomeProvider()];
  int indexScreen=0;


   List<String> textTile = ["Become a provider","Language","Change Password"];
   List<String> imageTile = ["assets/icons/01.svg","assets/icons/02.svg","assets/icons/03.svg"];

     final List<Map<String, dynamic>> viewedPlaced = [
    {'name': 'Bungalow House', 'image': 'assets/images/001.png',"rate":"4.9", "location":"Jakarta, Indonesia"},
     {'name': 'Mill Sper House', 'image': 'assets/images/002.png',"rate":"3.9", "location":"Jakarta, Indonesia"},
     {'name': 'Bungalow House', 'image': 'assets/images/003.jpg',"rate":"4.9", "location":"Jakarta, Indonesia"},
     {'name': 'Mill Sper House', 'image': 'assets/images/004.jpg',"rate":"3.9", "location":"Jakarta, Indonesia"},
     {'name': 'Mill Sper House', 'image': 'assets/images/005.jpg',"rate":"3.9", "location":"Jakarta, Indonesia"},
     {'name': 'Mill Sper House', 'image': 'assets/images/006.jpg',"rate":"3.9", "location":"Jakarta, Indonesia"},

  ];
    updateApp(){
    update();
  }


  updateapp(){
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
    phonenumber = TextEditingController();
    myServices.sharedPreferences.setString("roletype", "1");
    

    super.onInit();
  }
  
  
  
  @override
  goToScreens() {
    Get.to(screensSettings[indexScreen]);
  }

    @override
  goToNotificationsScreen() {
Get.toNamed(AppRoutsName.notifications);
  }
}