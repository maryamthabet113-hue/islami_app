import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:isalami_app/home/bottom_nav_bar.dart';
import '../core/colors/color_app.dart';
import '../core/images/image_app.dart';
import '../tabs/dates/dates_tab.dart';
import '../tabs/hadeth/hadeth_tab.dart';
import '../tabs/quran/quran_tab.dart';
import '../tabs/radio/radio_tab.dart';
import '../tabs/sebha/sebha_tab.dart';

class HomePage extends StatefulWidget
{ //bottom nav bar with navigate between screens
  //bg for each screen

  static const String routeName="homepage";


  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentindex=0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(decoration: BoxDecoration(
        image:DecorationImage(
            image: AssetImage("assets/images/${getImageBackgroundName()}.png"),
            fit:BoxFit.cover),
      ),
        child:  List_tab[currentindex],
      ),
      bottomNavigationBar:BottomNavBar(onChange: (index){
        currentindex=index;
        setState(() {

        });
      })
     ,
    );

  }
  List<Widget> List_tab =[
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    DatesTab(),
  ];

  String getImageBackgroundName()
  {
    switch (currentindex)
    {
      case 0: return "home_bg"  ;
      case 1 : return "hadeth_bg" ;
      case 2: return "sebha_bg"  ;
      case 3 : return "radio_bg" ;
      case 4: return "dates_bg"  ;
      default: return "home_bg" ;
    }
  }




}

