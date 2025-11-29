import 'dart:ui';

import 'package:flutter/material.dart';

class SmoothBottomNotchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final notchRadius = 55.0; // نصف قطر انحناء الفتحة الرئيسية
    final notchDepth = 40.0;  // عمق الفتحة

    // البدء من أعلى اليسار بخط مستقيم (بدون حواف مدورة هنا)
    path.moveTo(0, 0);

    // خط إلى أعلى اليمين
    path.lineTo(size.width, 0);

    // خط إلى أسفل اليمين (قبل الفتحة)
    path.lineTo(size.width, size.height);

    // --- إنشاء الفتحة المنحنية في المنتصف السفلي ---
    // الانتقال إلى نقطة بداية الفتحة من الجانب الأيمن
    path.lineTo(size.width / 2 + notchRadius, size.height);

    // منحنى بيزييه الأول: يرسم النصف الأيمن من الفتحة، ينحني إلى الداخل والأعلى
    path.quadraticBezierTo(
      size.width / 2 + (notchRadius * 0.7), size.height - notchDepth, // نقطة التحكم (أعلى وأقرب للمنتصف)
      size.width / 2, size.height - notchDepth, // النقطة النهائية (أعمق نقطة في المنتصف)
    );

    // منحنى بيزييه الثاني: يرسم النصف الأيسر من الفتحة، ينحني من المنتصف إلى اليسار والأسفل
    path.quadraticBezierTo(
      size.width / 2 - (notchRadius * 0.7), size.height - notchDepth, // نقطة التحكم (أعلى وأقرب للمنتصف)
      size.width / 2 - notchRadius, size.height, // النقطة النهائية (بداية الفتحة من اليسار)
    );
    // --- نهاية إنشاء الفتحة ---


    // خط إلى أسفل اليسار
    path.lineTo(0, size.height);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}