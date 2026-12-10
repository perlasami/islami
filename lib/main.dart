import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami/core/app_routes.dart';
import 'package:islami/core/app_theme.dart';
import 'package:islami/ui/screens/home/tabs/hadeeth/hadeeth_tab.dart';
import 'package:islami/ui/screens/sura/sura_screen.dart';

import 'ui/screens/home/homescreen.dart';
import 'introscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: Introscreen(),
      routes: {
        AppRoutes.homeRoute:(context)=>Homescreen(),
        AppRoutes.suraRoute:(context)=>SuraScreen(),
        AppRoutes.hadethDetailsRouteName:(context)=>HadeethTab(),
      },
    );
  }
}

