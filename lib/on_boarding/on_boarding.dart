import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:isalami_app/on_boarding/widget/dot_indicator.dart';
import 'package:isalami_app/on_boarding/widget/onboarding_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:islami_app/core/colors/color_app.dart';
// import 'package:islami_app/core/images/image_app.dart';
// import 'package:islami_app/home/home_page.dart';
// import 'package:islami_app/on_boarding/onboarding_data.dart';
// import 'package:islami_app/on_boarding/widget/dot_indicator.dart';
// import 'package:islami_app/on_boarding/widget/onboarding_page.dart';
// import 'package:shared_preferences/shared_preferences.dart';

import '../core/colors/color_app.dart';
import '../core/images/image_app.dart';
import '../home/home_page.dart';
import 'onboarding_data.dart';

class OnBoarding extends StatefulWidget
{
  static const String routeName="onboarding";

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  PageController pageController=PageController();

  int currentIndex=0;
  @override
  void initState() {
    super.initState();
    pageController.addListener(() {
      currentIndex=pageController.page?.toInt()??0; //if it is null make it equal 0
      setState(() {
      });
    });
    //What happens here? We listen to page changes.
    // When user swipes: We get current page number.
    //Save it in currentIndex
    //Call setState() to rebuild UI.
    //Why ?? 0? If page is null → make it 0.
  }
  //Why StatefulWidget? Because: currentIndex changes We use PageController We call setState() So the UI must rebuild.

  @override
  Widget build(BuildContext context) {
    //there is a class called onboarding data and it is include the data so we use it as a data type
    List<OnboardingData> onboardingList=[
      OnboardingData(imagePath:ImageApp.onboarding2,
          title: "Welcome To Islami App"),
      OnboardingData(imagePath:ImageApp.onboarding3,
          title: "Welcome To Islami App",
          description: "We Are Very Excited To Have You In Our Community"),
      OnboardingData(imagePath:ImageApp.onboarding4,
          title: "Reading the Quran",
          description: "Read, and your Lord is the Most Generous"),
      OnboardingData(imagePath:ImageApp.onboarding5,
          title: "Bearish",
          description: "Praise the name of your Lord, the Most High"),
      OnboardingData(imagePath:ImageApp.onboarding6,
          title: "Holy Quran Radio",
          description: "You can listen to the Holy Quran Radio through the application for free and easily"),
    ];
    return Scaffold(backgroundColor: ColorApp.Black,
      body:
      Column(
        children: [
          // Row(),
          Image.asset("assets/images/head.png"),
          // Container(
          //   child:Image.asset("assets/images/head.png"),
          // ),
          Expanded(
            //Shows multiple pages using PageView
            child:PageView.builder(
              controller: pageController,
              itemBuilder: (context ,index) =>
                  OnboardingPage(onboardingData:onboardingList[index]),
              itemCount: onboardingList.length,
            ),
          ),
          Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 6),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed:currentIndex !=0 ? (){
                          pageController.animateToPage(
                              currentIndex-1,
                              duration: Duration(microseconds: 400),
                              curve: Curves.fastOutSlowIn);
                        }:null,
                        style: TextButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor:ColorApp.Beige,
                          textStyle: TextStyle(fontSize: 16),
                        ),
                        child: Text(currentIndex !=0 ? "Back":"" ),
                      ),
                      TextButton(onPressed:(){
                        if(currentIndex==4)
                        {
                          _setOnboardingAsDone();
                        }
                        else {
                          pageController.animateToPage(
                              currentIndex + 1,
                              duration: Duration(microseconds: 400),
                              curve: Curves.fastOutSlowIn);
                        }
                      },
                          style: TextButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            foregroundColor:ColorApp.Beige ,
                            textStyle: TextStyle(fontSize: 16),
                          ),
                          child: Text(currentIndex ==4 ?"finish":"Next")),
                    ]),
              ),
              Row(
                mainAxisAlignment:MainAxisAlignment.center,
                children: [
                  DotIndicator(isActive: currentIndex==0),
                  DotIndicator(isActive: currentIndex==1),
                  DotIndicator(isActive: currentIndex==2),
                  DotIndicator(isActive: currentIndex==3),
                  DotIndicator(isActive: currentIndex==4),
                ],
              )
            ],
          )
        ],),
    );

  }
//Saves that onboarding is finished using SharedPreferences
  void _setOnboardingAsDone()async {
    SharedPreferences preferences =await SharedPreferences.getInstance();
    await preferences.setBool("firstTime",false);
    Navigator.pushNamed(context, HomePage.routeName);


  }
}
