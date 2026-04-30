import 'package:flutter/cupertino.dart';
//import 'package:islami_app/core/colors/color_app.dart';

import '../../core/colors/color_app.dart';

class DotIndicator extends StatelessWidget
{
  final bool isActive;
  DotIndicator ({required this.isActive,super.key});
  @override
  Widget build(BuildContext context) {
    return  AnimatedContainer(duration:Duration(microseconds: 200),
      margin: EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: isActive? 32:8, //if it is active then w=24 is not active =8
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isActive? ColorApp.Beige:ColorApp.Gray,
      ),
    );


  }
}