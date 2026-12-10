
import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/ui/screens/home/tabs/hadeeth/hadeeth_tab.dart';
import 'package:islami/ui/screens/home/tabs/quran/quran_tab.dart';
import 'package:islami/ui/screens/home/tabs/radio/radio_tab.dart';
import 'package:islami/ui/screens/home/tabs/sebha/sebha_tab.dart';
import 'package:islami/ui/screens/home/tabs/time/time_tab.dart';
import 'package:islami/ui/screens/widgets/most_recent_widget.dart';

class Homescreen  extends StatefulWidget{
  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int selectedIndex=0;
  List<Widget>tabList=[
    QuranTab(),HadeethTab(),SebhaTab(),RadioTab(),TimeTab()
  ];
  List<String>backgroundImages=[
    AppAssets.quranbg,AppAssets.hadethbg,AppAssets.sebhabg,AppAssets.radiobg,AppAssets.timebg
  ];
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.transparentColor,

      bottomNavigationBar: BottomNavigationBar(
        onTap: (index){
          selectedIndex=index;
          setState(() {

          });
        },
        currentIndex: selectedIndex,
          showSelectedLabels: true,
          showUnselectedLabels: false,
        selectedItemColor: Colors.white,
          unselectedItemColor: Colors.black,
          backgroundColor: Color(0XFFE2BE7F),
          type: BottomNavigationBarType.fixed,
          items: [
            _buildBottomNavigationBarItem(assetName: AppAssets.iconquran, label: 'Quran',index: 0),
            _buildBottomNavigationBarItem(assetName: AppAssets.iconhadeth, label: 'Hadith',index: 1),
            _buildBottomNavigationBarItem(assetName: AppAssets.iconsebha, label: 'Sibha',index: 2),
            _buildBottomNavigationBarItem(assetName: AppAssets.iconradio, label: 'Radio',index: 3),
            _buildBottomNavigationBarItem(assetName: AppAssets.icontime, label: 'Time',index: 4),


      ]),
      body: Stack(
       children: [
         Image.asset(backgroundImages[selectedIndex],width: double.infinity,fit: BoxFit.fill,height: double.infinity,),
      SafeArea(
        child: Column(
        children: [
        Image.asset(AppAssets.logo),
        Expanded(child: tabList[selectedIndex]),

        ],
        ),
      ) ],
      
      
      
        ),
      );
  }
  BottomNavigationBarItem _buildBottomNavigationBarItem({
    required String assetName,
    required String label,
    required int index,
    double radius = 20,
  }) {
    return BottomNavigationBarItem(
      icon: selectedIndex==index
          ? Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          color: AppColors.blackBgColor,
        ),
        child: ImageIcon(
          AssetImage(assetName),
        ),
      )
          : ImageIcon(
        AssetImage(assetName),
      ),
      label: label,
    );
  }
}