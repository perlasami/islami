import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_fonts.dart';
import 'package:islami/core/size.dart';
import 'package:islami/models/quran_ressources.dart';
import 'package:islami/models/suraModel.dart';

class SuraScreen extends StatefulWidget {
  const SuraScreen({super.key});


  @override
  State<SuraScreen> createState() => _SuraScreenState();

}

class _SuraScreenState extends State<SuraScreen> {
  late Suramodel suramodel1;
  List<String>suraVerses=[];
  String getSuraText(){
    String text='';
    for(int i=0;i<suraVerses.length;i++){
      text+='${suraVerses[i]}(${i+1})';
    };
    return text;
  }

  @override
  void initState() {

    WidgetsBinding.instance.addPostFrameCallback((_){
      getSuras(suramodel1.index);

    });



    super.initState();
  }
   getSuras(int index) async {

    String verses=await rootBundle.loadString('assets/Suras/${index+1}.txt');
    suraVerses=verses.trim().split("\n");
    setState(() {

    });
  }


  @override
  Widget build(BuildContext context) {
    final width = AppSize.getWidth(context);
    final height = AppSize.getHeight(context);
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is! Suramodel) {
      return Scaffold(
        backgroundColor: AppColors.blackColor,
        body: Center(
          child: Text('Invalid arguments', style: AppStyles.bold20Primary),
        ),
      );
    }
    suramodel1 = args;

    final size = MediaQuery.sizeOf(context);


    //final String formattedVerses = _buildFormattedVerses(index);

    return Scaffold(
      backgroundColor: AppColors.blackColor,
      appBar: AppBar(
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primaryColor),
        centerTitle: true,
        title: Text(
          suramodel1.nameEn,
          style: AppStyles.bold20Primary,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Image.asset(
                          AppAssets.left,
                          width: width * 0.2,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Image.asset(
                          AppAssets.right,
                          width: width * 0.2,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  suramodel1.nameAR,
                  style: AppStyles.bold20Primary,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width*0.05),
                child: Column(
                  children: [
                    Text.rich(
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      TextSpan(
                        children: [
                          for (int i = 0; i < suraVerses.length; i++) ...[
                            TextSpan(
                              text: suraVerses[i],
                              style: AppStyles.bold20Primary,
                            ),
                            TextSpan(
                              text: "[${i + 1}],",
                              style: AppStyles.bold20Primary,
                            ),
                          ],
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )
          ),
          Image.asset(
            AppAssets.bottom,
            width: width,
            fit: BoxFit.fitWidth,
            errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }



}
