import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_fonts.dart';
import 'package:islami/models/quran_ressources.dart';
import 'package:islami/models/suraModel.dart';

class SuraItem extends StatelessWidget {
  final Suramodel suramodel;

  const SuraItem( {super.key, required this.suramodel});
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    return Row(
      spacing: width * 0.06,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              AppAssets.vector,
              width: 52,
              height: 52,
              fit: BoxFit.contain,
            ),
            Text(
              '${suramodel.index + 1}',
              style: AppStyles.bold14White,
            ),
          ],
        ),
        Expanded(
          child: Column(
            spacing: height * 0.01,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                suramodel.nameEn,
                style: AppStyles.bold20White,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                '${suramodel.suraNumber} Verses',
                style: AppStyles.bold14White,
              ),
            ],
          ),
        ),
        Text(
          suramodel.nameAR,
          style: AppStyles.bold20White,
        ),
      ],
    );
  }
}