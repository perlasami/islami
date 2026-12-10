import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:islami/core/app_fonts.dart';
import 'package:islami/models/radio_ressources.dart';

class Radiowidget extends StatefulWidget {
  final int selectedIndex;
  const Radiowidget({
    super.key,
    required this.selectedIndex,
  });


  @override
  State<Radiowidget> createState() => _RadiowidgetState();



}

class _RadiowidgetState extends State<Radiowidget> {
  int? playingIndex;
  int? on_offIndex;
  @override

  @override
  Widget build(BuildContext context) {
    final List<String> items = widget.selectedIndex == 0
        ? RadioRessources.radioList
        : RadioRessources.recitersList;

    return ListView.separated(
        itemBuilder: (context, index) {
      final bool isPlaying = playingIndex == index;
      final bool isOn = on_offIndex == index;
           return
             Container(
               height: 133,
               width: 390,
               clipBehavior: Clip.antiAlias,
               decoration: BoxDecoration(
                 borderRadius: BorderRadius.circular(20),
                 color: AppColors.primaryColor,
               ),
               child: Stack(
                 children: [
                   Positioned(
                     left: 0,
                     right: 0,
                     bottom: -14,
                     height: 95,
                     child: Image.asset(
                       isPlaying ? AppAssets.wave : AppAssets.mask,
                       width: double.infinity,
                       height: 70,
                       fit: BoxFit.fill,
                     ),
                   ),
                   Padding(
                     padding: const EdgeInsets.all(15),
                     child: Column(
                       children: [
                         Expanded(
                           child: Text(
                             items[index],
                             style: AppStyles.jana21Black,
                           ),
                         ),
                         Expanded(
                           child: Row(
                             mainAxisAlignment: MainAxisAlignment.center,
                             children: [
                               InkWell(
                                 onTap: () {
                                   setState(() {
                                     playingIndex = isPlaying ? null : index;
                                   });
                                 },
                                 child: Image.asset(
                                   isPlaying ? AppAssets.pause : AppAssets.play,
                                   alignment: Alignment.center,
                                 ),
                               ),
                               const SizedBox(width: 13),
                               InkWell(
                                 onTap: () {
                                   setState(() {
                                     on_offIndex = isOn ? null : index;
                                   });
                                 },
                                 child: Image.asset(
                                   isOn ? AppAssets.volume_off : AppAssets.volume_on,
                                 ),
                               ),
                             ],
                           ),
                         ),
                       ],
                     ),
                   ),
                 ],
               ),
             );},
        separatorBuilder: (context, index) => SizedBox(height: 15,),
        itemCount: RadioRessources.radioList.length);
  }
}
