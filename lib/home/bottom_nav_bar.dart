import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:isalami_app/core/colors/color_app.dart';

class BottomNavBar extends StatefulWidget
{
  Function onChange;
  BottomNavBar({required this.onChange, super.key});
  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}
int currentindex=0;
class _BottomNavBarState extends State<BottomNavBar> {
  @override
  Widget build(BuildContext context) {
    return  BottomNavigationBar (
    //  showSelectedLabels: true,
    type: BottomNavigationBarType.fixed,
    unselectedItemColor:ColorApp.Black ,
    selectedItemColor: ColorApp.White,
    backgroundColor: ColorApp.Beige,
    currentIndex: currentindex,
    onTap: (value){
      currentindex=value;
      widget.onChange(currentindex);
      setState(() {});
    },
    items: [
      BottomNavigationBarItem(
          icon: buildNavbar(0,"quran"), label:"quran" ),
      BottomNavigationBarItem(
          icon: buildNavbar(1,"hadeth"),label:"hadeth" ),
      BottomNavigationBarItem(
          icon:buildNavbar(2, "sebha") ,label:"sebha" ),
      BottomNavigationBarItem(
          icon:buildNavbar(3, "radio") ,label:"radio" ),
      BottomNavigationBarItem(
          icon:buildNavbar(4, "dates"),label:"dates" ),
    ]
    );
  }
  Widget buildNavbar(int index,String imageName)
  {
    return index==currentindex
        ? Container(
        decoration: BoxDecoration(color:
        ColorApp.LightBlack,
            borderRadius: BorderRadius.circular(20)),
        padding: EdgeInsets.symmetric(vertical: 6,horizontal: 20),
        child: ImageIcon(AssetImage("assets/icons/$imageName.png")))
        : ImageIcon(AssetImage("assets/icons/$imageName.png"));

  }
}
