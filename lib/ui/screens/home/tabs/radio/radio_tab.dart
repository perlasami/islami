import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/ui/screens/home/tabs/radio/radio_tab.dart';
import 'package:islami/ui/screens/widgets/buttonwidget.dart';
import 'package:islami/ui/screens/widgets/radioWidget.dart';

class RadioTab extends StatefulWidget {
  @override
  State<RadioTab> createState() => _RadioTabState();
}

class _RadioTabState extends State<RadioTab> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 25,
      children: [
        Row(
          children: [
           InkWell(
               onTap: () {
                 setState(() {
                   selectedIndex = 0;
                 });
               },
               child: Buttonwidget(data: 'Radio',isSelected: selectedIndex == 0,)),
            InkWell(
                onTap: () {
                  setState(() {
                    selectedIndex = 1;
                  });
                },
                child: Buttonwidget(data: 'Reciters',isSelected: selectedIndex == 1,))
          ],
        ),
        Expanded(child: Radiowidget(selectedIndex: selectedIndex)),

      ],
    );
  }
}


