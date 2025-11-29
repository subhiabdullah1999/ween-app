import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TextSignUp extends StatelessWidget {
  final String textSignUp;
  const TextSignUp({
    super.key, required this.textSignUp,
  });

  @override
  Widget build(BuildContext context) {
    return Text(textSignUp.tr,style: 
    Theme.of(context).textTheme.titleLarge
    ,);
  }}