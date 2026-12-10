import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_fonts.dart';

class Buttonwidget extends StatelessWidget {
  String data;
 bool isSelected=false;
  Buttonwidget({required this.data,required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadiusGeometry.circular(12),color:isSelected?AppColors.primaryColor:AppColors.black_grey, ),

        width: 185,
        height: 40,
        child: Center(
            child:
            Text(data,
              style: isSelected?AppStyles.jana16Black:AppStyles.jana16White,textAlign: TextAlign.center,)),


      ),
    );
  }
}
