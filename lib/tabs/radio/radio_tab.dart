import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/images/image_app.dart';

class RadioTab extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
    return  Center(
      child: Column(
        children: [
          Container(
            child:Image.asset(ImageApp.head),
          )
        ],
      ),
    );
  }
}