import 'package:flutter/material.dart';

class CustomZisedBoxHeight extends StatelessWidget {
  final double heightCustom;
  const CustomZisedBoxHeight({
    super.key, required this.heightCustom,
    
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: heightCustom,);
  }
}