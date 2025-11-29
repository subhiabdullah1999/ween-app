
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:ween/core/constans/appNameRouts.dart';
import 'package:ween/view/screens/allreviews.dart';
import 'package:ween/view/screens/become_provider.dart';
import 'package:ween/view/screens/chat_screen.dart';
import 'package:ween/view/screens/chats.dart';
import 'package:ween/view/screens/home.dart';
import 'package:ween/view/screens/location_detaile.dart';
import 'package:ween/view/screens/login.dart';
import 'package:ween/view/screens/notifications.dart';
import 'package:ween/view/screens/onpoarding_flow.dart';
import 'package:ween/view/screens/reset_password.dart';
import 'package:ween/view/screens/search.dart';
import 'package:ween/view/screens/service_detailes.dart';
import 'package:ween/view/screens/service_personal_detailes.dart';
import 'package:ween/view/screens/sign_up.dart';
import 'package:ween/view/screens/splash.dart';
import 'package:ween/view/screens/store_detailes.dart';
import 'package:ween/view/screens/top_location.dart';
import 'package:ween/view/screens/veryfi_code.dart';



List<GetPage<dynamic>>? routes = [

  GetPage(
    name: "/",
    page: () => const SplashScreen(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 400)
  ),
  GetPage(
      name: AppRoutsName.signUp,
      page: () => const SignUp(),
      // middlewares: [MyMiddleWare()],
          transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
      ),
         GetPage(
    name:AppRoutsName.onBoardingflow,
    page: () => const OnboardingFlow(),
        transition: Transition.fadeIn,
    transitionDuration: Duration(milliseconds: 500)
  ),
   GetPage(
    name:AppRoutsName.confirmCode,
    page: () => const VeryfiCode(),
        transition: Transition.fadeIn,
    transitionDuration: Duration(milliseconds: 500)
  ),
  //      GetPage(
  //   name:AppRoutsName.signUp,
  //   page: () => const SignUp(),
  //       transition: Transition.zoom,
  //   transitionDuration: Duration(milliseconds: 500)
  // ),

  GetPage(
    name:AppRoutsName.login,
    page: () => const Login(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),
  GetPage(
    name:AppRoutsName.resetPassword,
    page: () => const ResetPassword(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),
   GetPage(
    name:AppRoutsName.home,
    page: () => const Home(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),
 
  GetPage(
    name:AppRoutsName.serviceDetailes,
    page: () => const ServiceDetailes(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),

   GetPage(
    name:AppRoutsName.servicePersonalDetailes,
    page: () => const ServicePersonalDetailes(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),
   GetPage(
    name:AppRoutsName.allreviews,
    page: () => const Allreviews(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),
   GetPage(
    name:AppRoutsName.chats,
    page: () => const Chats(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),
  GetPage(
    name:AppRoutsName.chatScreen,
    page: () => const ChatScreen(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),
   GetPage(
    name:AppRoutsName.notifications,
    page: () => const Notifications(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),
  GetPage(
    name:AppRoutsName.storeDetailes,
    page: () => const StoreDetailes(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),
  GetPage(
    name:AppRoutsName.search,
    page: () => const Search(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),
   GetPage(
    name:AppRoutsName.topLocation,
    page: () => const TopLocation(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),
  GetPage(
    name:AppRoutsName.locationDetaile,
    page: () => const LocationDetaile(),
        transition: Transition.zoom,
    transitionDuration: Duration(milliseconds: 500)
  ),
];
