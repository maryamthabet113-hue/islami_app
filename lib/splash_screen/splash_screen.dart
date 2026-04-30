import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:isalami_app/on_boarding/on_boarding.dart';
// import 'package:islami_app/core/colors/color_app.dart';
// import 'package:islami_app/core/images/image_app.dart';

import '../core/colors/color_app.dart';
import '../core/images/image_app.dart';

class SplashScreen extends StatefulWidget
{
  static const String routeName="/";

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void initState(){
    super.initState();
    Future.delayed(Duration(seconds:3))
        .then(
            (value)
        {
              Navigator.pushReplacementNamed(context, OnBoarding.routeName);
        }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: ColorApp.Black,
      body:
      Column(
        //mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(child:
          Image.asset(ImageApp.splash_screen,
            fit:BoxFit.cover,
          )),


        ],
      ),
    );
  }
}