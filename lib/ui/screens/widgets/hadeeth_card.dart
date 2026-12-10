import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_fonts.dart';
import 'package:islami/core/size.dart';

class HadithCard extends StatelessWidget {
  final String title;
  final String content;
  final VoidCallback onTap;

  const HadithCard({
    super.key,
    required this.title,
    required this.content,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = AppSize.getWidth(context);
    final height = AppSize.getHeight(context);
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: width * 0.01),
        padding: EdgeInsets.all(width * 0.05),
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
              style: AppStyles.bold24Black,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  content,
                  overflow: TextOverflow.fade,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: AppStyles.bold14Black,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}