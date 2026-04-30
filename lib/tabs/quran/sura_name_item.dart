import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:isalami_app/core/images/image_app.dart';


import '../../core/colors/color_app.dart';
import 'models/sura_model.dart';

class SuraNameItem extends StatelessWidget
{
  SuraModel model;
  SuraNameItem({required this.model,super.key});

@override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: Row(
        children: [
          Stack(
            alignment: Alignment.center,
              children: [Image.asset(ImageApp.sura_num),
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Container(
                  child: Text("${model.index+1}",style:GoogleFonts.elMessiri(
                    color: ColorApp.White,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),),
                ),
              ),

          ]),
          SizedBox(width: 16,),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(6.0),
              child: Column( crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(model.suraEn,style:GoogleFonts.elMessiri(
                    color: ColorApp.White,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),),
                  Text(
                    "${model.numOfVerses } Verses",
                    style: GoogleFonts.elMessiri(
                      color: ColorApp.White,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                ],
              ),
            ),
          ),


          Text(model.SuraAr,style:GoogleFonts.elMessiri(
            color: ColorApp.White,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),),



        ],
      ),
    );
  }
}