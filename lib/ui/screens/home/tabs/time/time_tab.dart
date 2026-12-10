import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_fonts.dart';
import 'package:islami/ui/screens/widgets/azkarWidget.dart';
import 'package:islami/ui/screens/widgets/timeWidget.dart';

class TimeTab extends StatelessWidget {
  const TimeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TimeWidget(),
            Text('Azkar',style: AppStyles.jana19White ,),
            AzkarWidget(),
          ],
        ),
      ),
    );
  }
}
