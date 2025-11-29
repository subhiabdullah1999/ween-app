
import 'package:flutter/material.dart';
import 'package:ween/core/constans/appColors.dart';

ThemeData themArabic = ThemeData(
    primarySwatch: Colors.blue,
    textTheme: const TextTheme(
      titleLarge: TextStyle(
          fontSize: 26,
          fontFamily: "Cairo",
          color: AppColors.blackColor2,
          fontWeight: FontWeight.w700),
      bodyMedium: TextStyle(
        color: AppColors.blackColor2,
        fontSize: 16,
        height: 1.3,
        fontFamily: "Cairo",
        fontWeight: FontWeight.w400
      ),
    ));

ThemeData themEnglish = ThemeData(
    primarySwatch: Colors.blue,
    textTheme: const TextTheme(
      titleLarge: TextStyle(
          fontSize: 26,
          fontFamily: "Cairo",
          color: AppColors.blackColor2,
          fontWeight: FontWeight.w700),
      bodyMedium: TextStyle(
        color: AppColors.blackColor2,
        fontSize: 16,
        height: 1.3,
        fontFamily: "Cairo",
        fontWeight: FontWeight.w400
      ),
    ));
