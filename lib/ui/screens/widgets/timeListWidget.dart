import 'package:flutter/material.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_fonts.dart';
import 'package:islami/models/time_ressoursces.dart';

class TimeListWidget extends StatefulWidget {
  const TimeListWidget({super.key});

  @override
  State<TimeListWidget> createState() => _TimeListWidgetState();
}

class _TimeListWidgetState extends State<TimeListWidget> {
  late final PageController _pageController;
  int currentIndex = 3;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: currentIndex,
      viewportFraction: 0.28, // Smaller fraction pulls neighboring cards closer together
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 138,
      child: PageView.builder(
        controller: _pageController,
        itemCount: TimeRessources.prayerTimes.length,
        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        itemBuilder: (context, index) {
          final bool isCentered = index == currentIndex;

          return Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              padding: const EdgeInsets.only(top: 5),
              margin: const EdgeInsets.symmetric(horizontal: 2), // Tighter horizontal gap
              width: isCentered ? 104 : 92,
              height: isCentered ? 132 : 114,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: AppColors.gradient,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 4,
                children: [
                  Text(
                    TimeRessources.prayerTimes[index],
                    style: AppStyles.jana16White,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    TimeRessources.prayerTimesHours[index],
                    style: AppStyles.jana32White,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    TimeRessources.hoursPeriod[index],
                    style: AppStyles.jana16White,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}