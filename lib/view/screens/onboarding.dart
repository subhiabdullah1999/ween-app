import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ween/controller/onboarding_flow_controller.dart';
import 'package:ween/core/constans/appColors.dart';
import 'package:ween/view/widghets/notch_clipper.dart';

import 'dart:math' as math;

class _CircularBorderPainter extends CustomPainter {
  final int step;
  final Color greenColor; // إضافة خاصية للون الأخضر
  final Color grayColor;  // إضافة خاصية للون الرمادي

  _CircularBorderPainter({required this.step, required this.greenColor, required this.grayColor});

  @override
  void paint(Canvas canvas, Size size) {
    final double strokeWidth = 3.0; // سمك الحافة
    final Offset center = Offset(size.width / 2, size.height / 2);
    // ضبط نصف القطر ليأخذ في الاعتبار سمك الحافة
    final double radius = math.min(size.width / 2, size.height / 2) - strokeWidth / 2;

    // رسم الحافة الرمادية بالكامل (الخلفية)
    final Paint grayPaint = Paint()
      ..color = grayColor // استخدام اللون الرمادي الممرر
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, grayPaint);

    // حساب زاوية الرسم الخضراء بناءً على الخطوة
    double sweepAngle = 0.0;
    if (step == 0) {
      sweepAngle = 2 * math.pi / 3; // ثلث الدائرة
    } else if (step == 1) {
      sweepAngle = 4 * math.pi / 3; // ثلثي الدائرة
    } else if (step == 2) {
      sweepAngle = 2 * math.pi; // الدائرة بالكامل
    }

    // رسم الحافة الخضراء
    final Paint greenPaint = Paint()
      ..color = greenColor // استخدام اللون الأخضر الممرر
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round; // لجعل نهايات الخط مستديرة (اختياري)

    // بدء الرسم من الأعلى (-math.pi / 2)
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2, // تبدأ من الأعلى
      sweepAngle,
      false,
      greenPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _CircularBorderPainter oldDelegate) {
    return oldDelegate.step != step || oldDelegate.greenColor != greenColor || oldDelegate.grayColor != grayColor;
  }
}

// ----------------------------------------------------
// 2. كلاس CircularProgressButton (زر التقدم الجديد)
// ----------------------------------------------------
class CircularProgressButton extends StatelessWidget {
  final RxInt currentStep;
  final VoidCallback onPressed;
  final Color greenColor;
  final Color grayColor;

  const CircularProgressButton({
    Key? key,
    required this.currentStep,
    required this.onPressed,
    this.greenColor = Colors.green, // لون افتراضي أخضر
    this.grayColor = Colors.grey,   // لون افتراضي رمادي
  }) : assert(currentStep >= 0 && currentStep <= 3), super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: CustomPaint(
        painter: _CircularBorderPainter(step: currentStep.toInt(), greenColor: greenColor, grayColor: grayColor),
        child: Container(
          padding: const EdgeInsets.all(8),
          width: 82, // حجم الكونتينر الخارجي (للحافة)
          height: 82,
          decoration: const BoxDecoration(
            color: Colors.transparent, // لجعل الخلفية شفافة لرؤية الحافة
            shape: BoxShape.circle,
          ),
          child: Container(
            width: 70, // حجم الكونتينر الداخلي (جسم الزر)
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  Colors.green.shade400,
                  Colors.green.shade700,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: IconButton(
              icon: const Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: 35,
              ),
              onPressed: onPressed, // يمكن أن يكون هنا أو على GestureDetector الخارجي
            ),
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// 3. تعديل OnboardingPage لاستخدام CircularProgressButton
// ----------------------------------------------------
class OnboardingPage extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  const OnboardingPage({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
    required this.onNext,
    required this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    // Get.put(OnboardingFlowControllerImp()); // لا تضعها هنا، الأفضل في Binding
    // أو إذا كنت متأكدًا أنها لم يتم وضعها بعد
    if (!Get.isRegistered<OnboardingFlowControllerImp>()) {
      Get.put(OnboardingFlowControllerImp());
    }

    return Scaffold(
      body: GetBuilder<OnboardingFlowControllerImp>(
        builder: (controller) => Stack(
          children: [
            // صورة الخلفية
            Positioned.fill(
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
              ),
            ),
            // بطاقة المحتوى
            Positioned(
              left: 20,
              right: 20,
              bottom: MediaQuery.of(context).size.height * 0.15,
              child: ClipPath(
                clipper: SmoothBottomNotchClipper(),
                child: Container(
                  width: 315,
                  height: 235,
                  padding: const EdgeInsets.all(14.0),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(25.0),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 23,
                              letterSpacing: 0.1,
                            ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        description,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                              color: AppColors.whiteColor,
                              fontWeight: FontWeight.w500,
                              fontSize: 16,
                              letterSpacing: 0.0,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            // الزر الدائري مع التقدم
            Positioned(
              left: MediaQuery.of(context).size.width / 2.55,
              bottom: MediaQuery.of(context).size.height * 0.065,
              child: CircularProgressButton(
                currentStep: controller.currentPageIndex, // تمرير الخطوة من الـ controller
                onPressed: onNext, // استخدام onNext الممررة للصفحة
                greenColor: AppColors.primaryColor, // استخدام لونك الأخضر المخصص
                grayColor: Colors.grey, // لون رمادي للحواف غير المكتملة
              ),
            ),
            // زر التخطي
            Positioned(
              bottom: 40,
              right: 30,
              child: GestureDetector(
                onTap: onSkip,
                child: const Text(
                  'Skip',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// لتشغيل المثال، ستحتاج إلى OnboardingFlowControllerImp
// مثال بسيط (يجب أن يكون لديك الكود الفعلي لـ GetX controller الخاص بك)
// ----------------------------------------------------
/*
import 'package:get/get.dart';

class OnboardingFlowControllerImp extends GetxController {
  RxInt _currentPageIndex = 0.obs;

  int get currentPageIndex => _currentPageIndex.value;

  void nextPage() {
    if (_currentPageIndex.value < 3) { // افترض أن لديك 4 صفحات (0, 1, 2, 3)
      _currentPageIndex.value++;
    } else {
      // قد تنتقل إلى شاشة أخرى أو تعيد تعيين
      _currentPageIndex.value = 0; // مثال: العودة للبداية
      // Get.offAll(() => HomeScreen()); // مثال: الانتقال إلى الشاشة الرئيسية
    }
    update(); // لتحديث الـ UI
  }

  void skipOnboarding() {
    // منطق التخطي، مثلاً الانتقال إلى الشاشة الرئيسية
    // Get.offAll(() => HomeScreen());
    print("Skipping onboarding!");
  }
}
*/