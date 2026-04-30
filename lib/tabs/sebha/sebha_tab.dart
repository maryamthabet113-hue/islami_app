import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
//import 'package:islami_app/core/colors/color_app.dart';
//import 'package:islami_app/core/images/image_app.dart';

import '../../core/colors/color_app.dart';
import '../../core/images/image_app.dart';

class SebhaTab extends StatefulWidget
{
  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter =0;
  List<String>tasbehList =["سبحان الله","الحمدلله","الله اكبر"];
  late String tasbehName=tasbehList[0];
  double angle=0;
  @override
  Widget build(BuildContext context) {
    return  Center(
        child: Column(
          children: [
            Container(
              child:Image.asset(ImageApp.head),
            ),
            Text("سَبِّحِ اسْمَ رَبِّكَ الأعلى",
                style:TextStyle(fontSize: 40,
                    color:Colors.white,
                    fontWeight:FontWeight.w700)),
            Expanded(
                child:Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    Row(),
                    Image.asset(ImageApp.sebha_tail,
                      height: MediaQuery.of(context).size.height*.14,
                    ),

                    Positioned.fill(
                        top: MediaQuery.of(context).size.height*.11,
                        child:
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Stack(
                              children:[
                                Transform.rotate(
                                  angle: angle,
                                  child: InkWell(
                                    onTap:(){
                                      _updateTasbeh();
                                    },
                                    child: Image.asset(ImageApp.sebha_body,
                                        width:double.infinity),
                                  ),
                                ),
                                Positioned(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Row(),
                                      Text(tasbehName,
                                        style: TextStyle(
                                          color:ColorApp.White,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 36,
                                        ),),
                                      SizedBox(height: 16,),
                                      Text(counter.toString(),
                                        style: TextStyle(
                                          color:ColorApp.White,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 36,
                                        ),),
                                      SizedBox(height: 100,),
                                    ],
                                  ),
                                ),
                              ]),
                        )),
                    // Expanded(
                    //   child: Image.asset(ImageApp.sebha_body,
                    //    // height: MediaQuery.of(context).size.height*.44,
                    //
                    //   ),
                    // )
                  ],
                )
            ),




          ],
        )

    );
  }

  void _updateTasbeh() {
    angle=angle+12;
    counter++;
    if (counter == 34)
    {
      counter =0;
      //tasbehName=tasbehList[1];
      tasbehName=tasbehList[(tasbehList.indexOf(tasbehName)+1)%3];
      //counter =0;
    }
    setState(() {

    });
  }
}

