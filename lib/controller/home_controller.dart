import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/core/constans/appNameRouts.dart';
import 'package:ween/core/services/services.dart';
import 'package:ween/view/screens/explore.dart';
import 'package:ween/view/screens/home_screen.dart';
import 'package:ween/view/screens/profile.dart';
import 'package:ween/view/screens/services.dart';
import 'package:ween/view/screens/stores.dart';

abstract class HomeController extends GetxController {}

class HomeControllerImp extends HomeController{
  MyServices myServices = Get.find();
    int curentpage = -1;

    updateapp(){
      update();
    }

  List<Widget> listPages = [
    const HomeScreen(),
    const Explore(),
    const Services(),
    const Stores(),
    const Profile(),
  ];

  List titleButtomAbbar = ["Explore","Services", "Stores", "Profile"];
  List<String> listIconData = [
    "assets/icons/iconExplore.svg",
    "assets/icons/iconServices.svg",
    "assets/icons/iconStores.svg",
    "assets/icons/iconProfile.svg"
  ];

  @override
  changePages(int index) {
    curentpage = index;
    update();
  }
     
}