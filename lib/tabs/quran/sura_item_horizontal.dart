import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:isalami_app/core/colors/color_app.dart';
import 'package:isalami_app/tabs/quran/models/sura_model.dart';

import '../../core/images/image_app.dart';

class SuraItemHorizontal extends StatelessWidget
{
  SuraModel model;
  SuraItemHorizontal({required this.model,super.key});
@override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal:24),
        decoration: BoxDecoration(
          color: ColorApp.Beige,
          borderRadius: BorderRadius.circular(15),


        ),
        child: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  //SizedBox(height: 20,),
                  Text(model.suraEn,
            style: GoogleFonts.elMessiri(
          color: ColorApp.Black,
          fontSize: 24,
          fontWeight: FontWeight.bold,),),
                  SizedBox(height: 8,),
                  Text(model.SuraAr,style: GoogleFonts.elMessiri(
                    color: ColorApp.Black,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,),),
                  SizedBox(height: 8,),
                  Text("${model.numOfVerses} Verses",
                    style: GoogleFonts.elMessiri(
                  color: ColorApp.Black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,),),

                ]),
            Image.asset(ImageApp.img_most_recent)
          ],
        ),
      )
    ;
  }
}