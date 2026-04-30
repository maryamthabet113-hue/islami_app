import 'package:flutter/material.dart';
// import 'package:islami_app/core/colors/color_app.dart';
// import 'package:islami_app/on_boarding/onboarding_data.dart';

import '../../core/colors/color_app.dart';
import '../onboarding_data.dart';
//this page it is about how i split my screen and there is no details in this page
class OnboardingPage extends StatelessWidget {
  final OnboardingData onboardingData;
  const OnboardingPage({required this.onboardingData ,super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          SizedBox(height:20,),
          Image.asset(onboardingData.imagePath),
          SizedBox(height:30,),
          Text(onboardingData.title,
            style: TextStyle(
              color: ColorApp.Beige,
              fontSize: 24,
              fontWeight:FontWeight.bold,
            ),
          ),
          SizedBox(height: 40,),
          if (onboardingData.description !=null)
            Text(onboardingData.description!,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: ColorApp.Beige,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
        ],
      ),
    );
  }
}