import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:ween/core/constans/appColors.dart';


class CustomNumberMobileWidget extends StatelessWidget {
  final String? hintText;
  final IconData? iconData;
  final IconData? suffixicon;
  final String? codeCuntry;

  final TextInputType? keyboardType;
  final TextEditingController? mycontroller;
  final String? Function(String?)? valid;
  final void Function()? ontapIcon;

  final bool? obsc;

  final void Function(PhoneNumber?)? fullNumber;

  const CustomNumberMobileWidget(
      {super.key,
      this.hintText,
      this.iconData,
      this.keyboardType,
      required this.mycontroller,
      required this.valid,
      this.obsc,
      this.ontapIcon,
      this.suffixicon,
      this.codeCuntry,
      required this.fullNumber});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: IntlPhoneField(
        
        style:  Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 14,fontWeight: FontWeight.w500),
        
        disableLengthCheck: true,
        onChanged: fullNumber,
        initialCountryCode: "SY",
        cursorColor: AppColors.primColor,
        obscureText: obsc == null || obsc == false ? false : true,
        // validator: valid,
        controller: mycontroller,
        // keyboardType: keyboardType,
        textAlign: TextAlign.center,
        decoration: InputDecoration(
          
          hintText: hintText!.tr,
          hintStyle: TextStyle(fontSize: 14, color: AppColors.blackColor),
          suffixIcon: InkWell(
            onTap: ontapIcon,
            child: Icon(suffixicon),
          ),
          suffixIconColor: obsc == false ? AppColors.redcolor : AppColors.gry2,
          prefixIcon: InkWell(
            child: Icon(
              iconData,
            ),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding:
              const EdgeInsets.symmetric(vertical: 17.5, horizontal: 5),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          filled: true,
          fillColor: AppColors.gry3.withOpacity(0.2),
          
        ),
      ),
    );
  }
}