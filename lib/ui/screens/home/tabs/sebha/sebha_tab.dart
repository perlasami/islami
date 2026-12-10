import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_fonts.dart';
import 'package:islami/core/size.dart';

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter = 0;
  int index = 0;

  final List<String> text = [
    'سبحان الله',
    'الحمد لله',
    'الله اكبر',
  ];

  void _incrementCounter() {
    setState(() {
      counter++;
      if (counter % 33 == 0) {
        index++;

        if (index == text.length) {
          index = 0;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = AppSize.getWidth(context);
    final height = AppSize.getHeight(context);

    return Center(
      child: Column(
        spacing: 8,
        children: [
          Text(
            "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
            style: AppStyles.jana36White,
          ),
          Stack(
            children: [
              Image.asset(
                AppAssets.sebha2,
                width: width * 1,
                height: height * 0.5,
                fit: BoxFit.fill,
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: 200),
                  child: Column(
                    spacing: 15,
                    children: [
                      Text(
                        text[index],
                        style: AppStyles.jana36White,
                      ),
                      TextButton(
                        onPressed: _incrementCounter,
                        child: Text(
                          "$counter",
                          style: AppStyles.jana36White,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}