import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:get/utils.dart';
import 'package:ween/controller/onboarding_flow_controller.dart';
import 'package:ween/view/screens/onboarding.dart';

class OnboardingFlow extends StatelessWidget {
  const OnboardingFlow({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnboardingFlowControllerImp());
    return Scaffold(
      body: GetBuilder<OnboardingFlowControllerImp>(builder: (controller)=>
      PageView(
        controller:controller. pageController,
        // physics: const NeverScrollableScrollPhysics(), // منع التمرير اليدوي
        children: [
          OnboardingPage(
            imagePath: 'assets/images/onboarding1.jpg', 
            title: 'Welcome To Ween',
            description: 'Discover the most prominent tourist attractions, plan trips and search for the best deals. Let us determine your destination and be your passport to unforgettable adventures!',
            onNext:controller. goToNextPage,
            onSkip:controller. finishOnboarding,
          ),
          OnboardingPage(
            imagePath: 'assets/images/onboarding2.jpg', 
            title: 'Explore New Destinations',
            description: 'Uncover hidden gems and popular spots. Our app helps you find the perfect place for your next adventure, whether it\'s a bustling city or a serene beach.',
            onNext:controller. goToNextPage,
            onSkip:controller. finishOnboarding,
          ),
          OnboardingPage(
            imagePath: 'assets/images/onboarding3.jpg', 
            title: 'Plan Your Perfect Trip',
            description: 'From flights to hotels and activities, organize every detail of your journey with ease. Get personalized recommendations and exclusive deals.',
            onNext:controller. goToNextPage, 
            onSkip:controller. finishOnboarding,
          ),
        ],
      ),
      )
    );
  }
}