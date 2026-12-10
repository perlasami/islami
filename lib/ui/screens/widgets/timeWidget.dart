
import 'package:flutter/cupertino.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_fonts.dart';
import 'package:islami/ui/screens/widgets/timeListWidget.dart';

class TimeWidget extends StatelessWidget {
  const TimeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 390,
      height: 301,
      decoration: BoxDecoration(borderRadius: BorderRadiusGeometry.circular(40),color: AppColors.brown,image: DecorationImage(image: AssetImage(AppAssets.time_container))
      ),
      child: Column(
        spacing: 10,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5,right: 1,left: 10),
            child: Row(
              spacing: 36,
              children: [
                Expanded(
                  child: Text('''16 Jul,
 2024
                  ''',style: AppStyles.jana21White,),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 5,
                    children: [
                      Text('Pray Time',style: AppStyles.jana19brownopacity,),
                      Text('Tuesday',style: AppStyles.jana21drakbrwon,),
                    ],
                  ),
                ),
                Expanded(
                  child: Text('''09 Muh,
   1446
                  ''',style: AppStyles.jana21White,),
                ),

              ],
            ),
          ),
          SizedBox(child: TimeListWidget(),height: 128,),
          Padding(
            padding: const EdgeInsets.only(top: 10,left: 5,right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(child: Text('Next Pray - 02:32',style: AppStyles.jana16Black,textAlign: TextAlign.center,)),
                Image.asset(AppAssets.muted_mic)

              ],
            ),
          )

        ],
      ),
    );
  }
}
