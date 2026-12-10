import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_fonts.dart';
import 'package:islami/core/app_fonts.dart';
import 'package:islami/core/size.dart';

class MostRecentWidget extends StatelessWidget {
  const MostRecentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final width = AppSize.getWidth(context);
    final height = AppSize.getHeight(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: height * 0.01,
      children: [
        Text(
          'Most Recently',
          style: AppStyles.bold16White,
        ),
        SizedBox(
          height: height * 0.17,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 20,
            separatorBuilder: (context, index) => SizedBox(
              width: width * 0.04,
            ),
            itemBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.02,
                  vertical: height * 0.02,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: AppColors.primaryColor,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: width * 0.04,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Al-Anbiya',
                          style: AppStyles.bold24Black,
                        ),
                        Text(
                          'الأنبياء',
                          style: AppStyles.bold24Black,
                        ),
                        Text(
                          '112 verses',
                          style: AppStyles.bold14Black,
                        ),
                      ],
                    ),
                    Image.asset(
                      AppAssets.most_recent,
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}