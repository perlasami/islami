import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/core/app_routes.dart';
import 'package:islami/models/hadeethmodel.dart';
import 'package:islami/ui/screens/widgets/hadeeth_card.dart';

class HadeethTab extends StatefulWidget {
   HadeethTab({super.key});


  @override
  State<HadeethTab> createState() => _HadeethTabState();
}


class _HadeethTabState extends State<HadeethTab> {
  @override
  void initState() {
    getHadeethContent();
    super.initState();
  }
  List<HadeethModel> hadeeths=[];

  @override

  Widget build(BuildContext context) {
    return CarouselSlider.builder(
      itemCount: hadeeths.length,
      itemBuilder: (context, index, realIndex) => HadithCard(
        title: hadeeths[index].title,
        content: hadeeths[index].hadeethContent.join(),
        onTap: () {
          Navigator.pushNamed(context, AppRoutes.hadethDetailsRouteName);
        },
      ),
      options: CarouselOptions(
        height: double.infinity,
        viewportFraction: 0.8,
        enlargeCenterPage: true,
        enlargeFactor: 0.3,
        enableInfiniteScroll: true,
      ),
    );
  }

  getHadeethContent() async {
    for(int i=1;i<=50;i++){
      String hadeeth=await rootBundle.loadString("assets/Hadeeth/h${i}.txt");
      List<String>lines=hadeeth.split("\n");
      String hadeethTitle=lines[0];
      lines.removeAt(0);

      HadeethModel hadeethmodel1=HadeethModel(title: hadeethTitle, hadeethContent: lines);
      hadeeths.add(hadeethmodel1);
      setState(() {

      });

    }
  }
}
