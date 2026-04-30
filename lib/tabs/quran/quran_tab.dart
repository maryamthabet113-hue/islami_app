import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:isalami_app/core/colors/color_app.dart';
import 'package:isalami_app/tabs/quran/sura_details/sura_details_screen.dart';
import 'package:isalami_app/tabs/quran/sura_item_horizontal.dart';
import 'package:isalami_app/tabs/quran/sura_name_item.dart';
import '../../core/images/image_app.dart';
import 'models/sura_model.dart';

class QuranTab extends StatefulWidget {
  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {

  // controller بتاع البحث
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // لما النص يتغير ينفذ onSearch
    searchController.addListener(onSearch);
  }

  // onSearch() {
  //   // empty the list because i will search
  //   SuraModel.searchResult.clear();
  //
  //   // النص اللي المستخدم كتبه
  //   String text = searchController.text;
  //
  //   if (text.isNotEmpty) {
  //     // loop على أسماء السور بالانجليزي
  //     for (String data in SuraModel.suraNameEn) {
  //       if (data.toLowerCase().contains(text.toLowerCase())) {
  //         SuraModel.searchResult.add(data);
  //       }
  //     }
  //   }
  //
  //   setState(() {});
  // }

  void onSearch() {
    SuraModel.searchResult.clear();

    String text = searchController.text.trim();
    if (text.isEmpty) {
      setState(() {});
      return;
    }

    for (int i = 0; i < SuraModel.suraNameEn.length; i++) {
      String enName = SuraModel.suraNameEn[i];
      String arName = SuraModel.suraNameAr[i];

      if (enName.toLowerCase().contains(text.toLowerCase()) ||
          arName.contains(text)) {
        SuraModel.searchResult.add(i); // نخزن الإندكس
      }
    }

    setState(() {});
  }



  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: ListView(
        children: [
          Image.asset(ImageApp.head),

          const SizedBox(height: 10),

          _searchItem(),

          const SizedBox(height: 12),

          // يظهر فقط لما مربع البحث فاضي
          if (searchController.text.isEmpty) ...[
            Text(
              "Most Recently",
              style: GoogleFonts.elMessiri(
                color: ColorApp.White,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Container(
              height: 150,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                separatorBuilder: (context, index) =>
                const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  return SuraItemHorizontal(
                    model: SuraModel.getSuraModel(index),
                  );
                },
                itemCount: SuraModel.listCounts,
              ),
            ),
          ],

          const SizedBox(height: 12),

          Text(
            "Suras List",
            style: GoogleFonts.elMessiri(
              color: ColorApp.White,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: searchController.text.isEmpty
                ? SuraModel.listCounts
                : SuraModel.searchResult.length,
            separatorBuilder: (_, __) =>
            const Divider(indent: 40, endIndent: 40),
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  final sura = searchController.text.isEmpty
                      ? SuraModel.getSuraModel(index)
                      : SuraModel.getSelectedSuraModel(index);

                  Navigator.pushNamed(
                    context,
                    SuraDetailsScreen.routeName,
                    arguments: sura,
                  );
                },

                child: SuraNameItem(
                  model: searchController.text.isEmpty
                      ? SuraModel.getSuraModel(index)
                      : SuraModel.getSelectedSuraModel(index),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _searchItem() {
    return TextField(
      controller: searchController,
      cursorColor: ColorApp.White,
      style: GoogleFonts.elMessiri(
        color: ColorApp.White,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      decoration: InputDecoration(
        hintText: "Sura Name",
        prefixIcon: Image.asset(ImageApp.prefix_search),
        hintStyle: GoogleFonts.elMessiri(
          color: ColorApp.White,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: ColorApp.Beige, width: 4),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: ColorApp.Beige, width: 4),
        ),
      ),
    );
  }
}
