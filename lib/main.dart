import 'package:flutter/material.dart';
import 'package:isalami_app/splash_screen/splash_screen.dart';
import 'package:isalami_app/tabs/quran/sura_details/sura_details_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
//import 'package:islami_app/home/home_page.dart';
//import 'package:islami_app/on_boarding/on_boarding.dart';
//import 'package:islami_app/splash_screen/splash_screen.dart';

import 'home/home_page.dart';
import 'on_boarding/on_boarding.dart';

void main() async
{
  WidgetsFlutterBinding.ensureInitialized();
  var isFirstTime =await _chekFirstTime();
 runApp( MyApp(firstTime:isFirstTime));
}
 Future<bool> _chekFirstTime() async
 {
   SharedPreferences preferences =await SharedPreferences.getInstance();
   var firstTime = preferences.getBool("firstTime")??true;
   return firstTime;
 }
class MyApp extends StatelessWidget
{
  final bool firstTime;
  const MyApp({required this.firstTime ,super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        //initialRoute:firstTime? OnBoarding.routeName :HomePage.routeName,
        initialRoute: SplashScreen.routeName,
        routes: {

          OnBoarding.routeName :(context)=>OnBoarding(),
          SuraDetailsScreen.routeName:(context)=>SuraDetailsScreen(),
          HomePage.routeName :(context)=>HomePage(),
          SplashScreen.routeName : (context)=>SplashScreen(), //pls do it maryom
          //HomePage.routeName : (context)=> HomePage(),
        }

      //home:HomePage() ,
    );
  }
}

