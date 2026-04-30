import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:isalami_app/core/colors/color_app.dart';
import 'package:isalami_app/core/images/image_app.dart';
import 'package:isalami_app/tabs/quran/models/sura_model.dart';

class SuraDetailsScreen extends StatefulWidget
{
  static const String routeName="suraDetails";

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses=[]; //i did it to make the lines global from loadSuraFile to use it

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final suraModel =
      ModalRoute.of(context)!.settings.arguments as SuraModel;
      loadSuraFile(suraModel.index + 1);
    });
  }
// ليه استخدمنا addPostFrameCallback؟
// //  لأنcontext
// //  مينفعش نستخدمه مباشرة في initState
// //  فبنستنى أول frame يخلص وبعدها نقرأ argument

  @override
  Widget build(BuildContext context) {
    var suraModel =ModalRoute.of(context)?.settings.arguments as SuraModel;
    //  if(verses.isEmpty)
    // { loadSuraFile(suraModel.index+1);}
    return Scaffold(
      backgroundColor: ColorApp.Black,
      appBar: AppBar(
        title:
        Text(suraModel.suraEn,
          style: GoogleFonts.elMessiri(
            color: ColorApp.Gold,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),),
        backgroundColor: ColorApp.Black,
        centerTitle:true,
        iconTheme: IconThemeData(color:ColorApp.Gold),
      ),
      body: Stack(
        //alignment: Alignment.topCenter,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                        Image.asset(ImageApp.img_left_corner),
                          Expanded(
                            child: Text("${suraModel.SuraAr}",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.elMessiri(
                                color: ColorApp.Gold,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),),
                          ),
                      // SizedBox(width :40,),
                       Image.asset(ImageApp.img_right_corner),
                    ],
                  ),
                ),


                Expanded(
                  child: ListView.separated(
                    separatorBuilder:(context,index)=> SizedBox(height: 16,),
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    itemBuilder: (context,index){
                    return
            Container(
              padding: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                border: Border.all(color: ColorApp.Gold),
              borderRadius: BorderRadius.circular(15)
            ),
              child:
                  Directionality(textDirection: TextDirection.rtl,
                    child: Text.rich(textAlign:TextAlign.center,
                        TextSpan(
                      children:[
                        TextSpan(text: verses[index],
                        style: GoogleFonts.aBeeZee(
                      color: ColorApp.Gold,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ), ),

                        TextSpan(text: "(${index+1})",
                          style: GoogleFonts.aBeeZee(
                            color: ColorApp.Gold,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),),

                      ]

                    )),
                  ),
              // Text("${verses[index]} ($index)",
              // textAlign: TextAlign.center,
              // style: GoogleFonts.aBeeZee(
              //   color: ColorApp.Gold,
              //   fontSize: 26,
              //   fontWeight: FontWeight.bold,
              // ),),
            );
                  },
                    itemCount: verses.length,

                  ),
                ),
                Container(
                  child: Image.asset(ImageApp.img_bottom_decoration,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> loadSuraFile (int index)
  async {
    String suraFile = await rootBundle.loadString("assets/files/quran/$index.txt");
    print(suraFile);
    List <String> lines = suraFile.split("\n");
    print(lines);
    setState(() {
      verses=lines;

    });
  }
}