import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/binding.dart';
import 'package:ween/core/localization/localizationController.dart';
import 'package:ween/core/localization/translation.dart';
import 'package:ween/core/services/services.dart';
import 'package:ween/routs.dart';



void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  await initialServices();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    LocalizationController controller = Get.put(LocalizationController());

    return GetMaterialApp(
      translations: MyTranslation(),
      locale: controller.language,
      initialBinding: Binding(),
       title: 'Ween',
       debugShowCheckedModeBanner: false,
      theme: controller.appTheme,
      getPages: routes,
    
      
    );
  }
}


