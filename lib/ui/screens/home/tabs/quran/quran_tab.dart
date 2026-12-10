import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_fonts.dart';
import 'package:islami/core/app_routes.dart';
import 'package:islami/core/size.dart';
import 'package:islami/models/quran_ressources.dart';
import 'package:islami/models/suraModel.dart';
import 'package:islami/ui/screens/widgets/most_recent_widget.dart';
import 'package:islami/ui/screens/widgets/sura_item.dart';

class QuranTab extends StatefulWidget {
   QuranTab({super.key});


  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  @override
  void initState() {
    filterlist=QuranRessources.suralist;
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final width = AppSize.getWidth(context);
    final height = AppSize.getHeight(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: height * 0.02,
          children: [
            TextField(
              onChanged: onChanged,
              style: AppStyles.bold20White,
              cursorColor: AppColors.primaryColor,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    width: 2,
                    color: AppColors.primaryColor,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    width: 2,
                    color: AppColors.primaryColor,
                  ),
                ),
                hintText: 'Sura Name',
                hintStyle: AppStyles.bold16White,
                prefixIcon: Image.asset(AppAssets.iconsearch),
              ),
            ),
            const MostRecentWidget(),
            Text(
              'Sura List',
              style: AppStyles.bold16White,
            ),
            ListView.separated(
              physics: NeverScrollableScrollPhysics(

              ),shrinkWrap: true,
              itemCount: filterlist.length,
              itemBuilder: (BuildContext context, int index) {
                return InkWell(
                  onTap: (){
                    Navigator.of(context).pushNamed(AppRoutes.suraRoute,arguments:filterlist[index]
                   );
                  },
                    child: SuraItem(suramodel: filterlist[index],));
              },
              separatorBuilder: (context, index) {
                return Divider(
                  color: Colors.white54,
                  thickness: 1,
                  indent: width * 0.1,
                  endIndent: width * 0.1,
                  height: height * 0.03,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  List<Suramodel> filterlist=[];

  onChanged(String text){
     filterlist=QuranRessources.suralist.where((sura)=>sura.nameAR.contains(text)).toList();
     setState(() {

     });
  }
}