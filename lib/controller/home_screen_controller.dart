import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/core/constans/appNameRouts.dart';

abstract class HomeScreenController extends GetxController {
  goToNotificationsScreen();
  goToSearchScreen();
   goToTopLocationScreen();
}

class HomeScreenControllerImp extends HomeScreenController{
  int indexItem =0 ;
  int indexItemCat =0 ;
  int indexItemServices =0 ;
  int indexItemHotels =0 ;
  int indexItemTopLocation =0 ;
  int indexItemRatedPlace =0 ;
  int indexItemViewedPlace =0 ;



  bool isFavorit  = false;



  updateApp(){
    update();
  }

  List <Map<String,dynamic>> categories = [{
    "name":"all",
    "icon":null ,
    
  },
  {
    "name":"Hotels",
    "icon":Icons.hotel,
  },
  {
    "name":"Restaurants",
    "icon":Icons.restaurant_menu,
  },
  {
    "name":"Resorts",
    "icon":Icons.beach_access_sharp
  },
   {
    "name":"Resorts",
    "icon":Icons.beach_access_sharp,
  }, {
    "name":"Resorts",
    "icon":Icons.beach_access_sharp,
  }, {
    "name":"Resorts",
    "icon":Icons.beach_access_sharp,
  },
  {
    "name":"all",
    "icon":null,
  },
  

  ];

  List<Map<String,dynamic>>  cat = [
    {
      "image":"assets/images/81.jpg",
      "name":"Weekly \nBazaar",
      "desc":"All discount up to 60%"
    },
    {
      "image":"assets/images/82.jpg",
      "name":"Summer \nVacation",
      "desc":"All discount up to 60%"
    },
      {
      "image":"assets/images/83.png",
      "name":"Weekly \nBazaar",
      "desc":"All discount up to 60%"
    },
      {
      "image":"assets/images/81.jpg",
      "name":"Weekly \nBazaar",
      "desc":"All discount up to 60%"
    },
    
  ];

   final List<Map<String, dynamic>> stories = [
    {'name': 'Doctors', 'image': 'assets/images/91.jpg'},
    {'name': 'Lawyers', 'image': 'assets/images/92.jpg'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    {'name': 'Barbers', 'image': 'assets/images/94.jpg'},
    {'name': 'Electrical', 'image': 'assets/images/95.png'},
    {'name': 'Lawyers', 'image': 'assets/images/92.jpg'},
    {'name': 'Driving schools', 'image': 'assets/images/93.png'},
    


  ];

  
   final List<Map<String, dynamic>> topLocation = [
    {'name': 'Bali', 'image': 'assets/images/201.jpg'},
    {'name': 'Jakarta', 'image': 'assets/images/202.jpg'},
    {'name': 'Yogyakarta schools', 'image': 'assets/images/203.jpg'},
    {'name': 'Jakarta', 'image': 'assets/images/204.jpg'},
    {'name': 'Yogyakarta', 'image': 'assets/images/205.jpg'},
    {'name': 'Jakarta', 'image': 'assets/images/202.jpg'},
    {'name': 'Yogyakarta schools', 'image': 'assets/images/203.jpg'},
    


  ];

   final List<Map<String, dynamic>> hotels = [
    {'name': 'Wings Tower', 'image': 'assets/images/101.jpg',"rate":"4.9", "location":"Jakarta, Indonesia"},
     {'name': 'Mill Sper House', 'image': 'assets/images/102.jpg',"rate":"3.9", "location":"Jakarta, Indonesia"},
     {'name': 'Wings Tower', 'image': 'assets/images/101.jpg',"rate":"4.9", "location":"Jakarta, Indonesia"},
     {'name': 'Mill Sper House', 'image': 'assets/images/102.jpg',"rate":"3.9", "location":"Jakarta, Indonesia"},

  ];

  final List<Map<String, dynamic>> ratedPlace = [
    {'name': 'Bungalow House', 'image': 'assets/images/220.png',"rate":"4.9", "location":"Jakarta, Indonesia"},
     {'name': 'Mill Sper House', 'image': 'assets/images/102.jpg',"rate":"3.9", "location":"Jakarta, Indonesia"},
     {'name': 'Bungalow House', 'image': 'assets/images/101.jpg',"rate":"4.9", "location":"Jakarta, Indonesia"},
     {'name': 'Mill Sper House', 'image': 'assets/images/102.jpg',"rate":"3.9", "location":"Jakarta, Indonesia"},

  ];

  final List<Map<String, dynamic>> viewedPlaced = [
    {'name': 'Bungalow House', 'image': 'assets/images/301.jpg',"rate":"4.9", "location":"Jakarta, Indonesia"},
     {'name': 'Mill Sper House', 'image': 'assets/images/302.png',"rate":"3.9", "location":"Jakarta, Indonesia"},
     {'name': 'Bungalow House', 'image': 'assets/images/301.jpg',"rate":"4.9", "location":"Jakarta, Indonesia"},
     {'name': 'Mill Sper House', 'image': 'assets/images/102.jpg',"rate":"3.9", "location":"Jakarta, Indonesia"},

  ];

  isvaforite(){
     if(isFavorit==false){
                          isFavorit=true;
                        }else{
                          isFavorit=false;
                        }
  }
  
  @override
  goToNotificationsScreen() {
Get.toNamed(AppRoutsName.notifications);
  }
  
  @override
  goToSearchScreen() {
    Get.toNamed(AppRoutsName.search);
  }

  @override
  goToTopLocationScreen() {
   Get.toNamed(AppRoutsName.topLocation);
  }

}