import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami/core/app_routes.dart';

class Introscreen extends StatelessWidget {
  const Introscreen({super.key});


  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      globalBackgroundColor: const Color(0xFF202020),
      pages: [
        PageViewModel(
          titleWidget: Image.asset(
            "assets/images/Frame 3.png",
            height: 280,
            fit: BoxFit.contain,

          ),
          body: "Welcome to Islami App",
          image: Image.asset(
            "assets/images/Group 31.png",
            height: 280,
            width: 430,
            alignment: Alignment.center,
          ),
          decoration: const PageDecoration(
            imagePadding: EdgeInsets.only(top: 10, bottom: 20),
            titlePadding: EdgeInsets.only( top: 0,bottom: 7),
            bodyPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
            pageColor: Color(0xFF202020),
            bodyTextStyle: TextStyle(
              color: Color(0XFFE2BE7F),
              fontSize: 20,
              fontWeight: FontWeight.w700
            ),
          ),
        ),
        PageViewModel(
          titleWidget: Image.asset(
            "assets/images/page2.png",
            height: 250,
            fit: BoxFit.contain,

          ),
          bodyWidget: Column(
           spacing: 17,
            children: [
              Text("Welcome to Islami ",style: TextStyle(color: Color(0XFFE2BE7F),   fontSize: 20,
                  fontWeight: FontWeight.w700),),
              Text("We Are Very Excited To Have You In Our Community",style: TextStyle(color: Color(0XFFE2BE7F),   fontSize: 14,
                  fontWeight: FontWeight.w700),textAlign: TextAlign.center,),
            ],
          ),
          image: Image.asset(
            "assets/images/Group 31.png",
            height: 300,
            width: 430,
            alignment: Alignment.center,
          ),
          decoration: const PageDecoration(
            imagePadding: EdgeInsets.only(top: 20, bottom: 40),
            titlePadding: EdgeInsets.only( top: 0,bottom: 7),
            bodyPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            pageColor: Color(0xFF202020),
            bodyTextStyle: TextStyle(
                color: Color(0XFFE2BE7F),
                fontSize: 20,
                fontWeight: FontWeight.w700
            ),
          ),
        ),
        PageViewModel(
          titleWidget: Image.asset(
            "assets/images/page3.png",
            height: 250,
            fit: BoxFit.contain,

          ),
          bodyWidget: Column(
            spacing: 17,
            children: [
              Text("Reading the Quran ",style: TextStyle(color: Color(0XFFE2BE7F),   fontSize: 20,
                  fontWeight: FontWeight.w700),),
              Text("Read, and your Lord is the Most Generous",style: TextStyle(color: Color(0XFFE2BE7F),   fontSize: 14,
                  fontWeight: FontWeight.w700),textAlign: TextAlign.center,),
            ],
          ),
          image: Image.asset(
            "assets/images/Group 31.png",
            height: 300,
            width: 430,
            alignment: Alignment.center,
          ),
          decoration: const PageDecoration(
            imagePadding: EdgeInsets.only(top: 20, bottom: 40),
            titlePadding: EdgeInsets.only( top: 0,bottom: 7),
            bodyPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            pageColor: Color(0xFF202020),
            bodyTextStyle: TextStyle(
                color: Color(0XFFE2BE7F),
                fontSize: 20,
                fontWeight: FontWeight.w700
            ),
          ),
        ),
        PageViewModel(
          titleWidget: Image.asset(
            "assets/images/page4.png",
            height: 250,
            fit: BoxFit.contain,

          ),
          bodyWidget: Column(
            spacing: 17,
            children: [
              Text("Bearish ",style: TextStyle(color: Color(0XFFE2BE7F),   fontSize: 20,
                  fontWeight: FontWeight.w700),),
              Text("Praise the name of your Lord, the Most High",style: TextStyle(color: Color(0XFFE2BE7F),   fontSize: 16,
                  fontWeight: FontWeight.w700),textAlign: TextAlign.center,),
            ],
          ),
          image: Image.asset(
            "assets/images/Group 31.png",
            height: 300,
            width: 430,
            alignment: Alignment.center,
          ),
          decoration: const PageDecoration(
            imagePadding: EdgeInsets.only(top: 20, bottom: 40),
            titlePadding: EdgeInsets.only( top: 0,bottom: 7),
            bodyPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            pageColor: Color(0xFF202020),
            bodyTextStyle: TextStyle(
                color: Color(0XFFE2BE7F),
                fontSize: 20,
                fontWeight: FontWeight.w700
            ),
          ),
        ),
        PageViewModel(
          titleWidget: Image.asset(
            "assets/images/page5.png",
            height: 250,
            fit: BoxFit.contain,

          ),
          bodyWidget: Column(
            spacing: 17,
            children: [
              Text("Holy Quran Radio",style: TextStyle(color: Color(0XFFE2BE7F),   fontSize: 20,
                  fontWeight: FontWeight.w700),),
              Text("You can listen to the Holy Quran Radio through the application for free and easily",style: TextStyle(color: Color(0XFFE2BE7F),   fontSize: 14,
                  fontWeight: FontWeight.w700),textAlign: TextAlign.center,),
            ],
          ),
          image: Image.asset(
            "assets/images/Group 31.png",
            height: 300,
            width: 430,
            alignment: Alignment.center,
          ),
          decoration: const PageDecoration(
            imagePadding: EdgeInsets.only(top: 20, bottom: 40),
            titlePadding: EdgeInsets.only( top: 0,bottom: 7),
            bodyPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            pageColor: Color(0xFF202020),
            bodyTextStyle: TextStyle(
                color: Color(0XFFE2BE7F),
                fontSize: 20,
                fontWeight: FontWeight.w700
            ),
          ),
        ),
      ],
      showSkipButton: false,
      showBackButton: true,
      back: const Text(
        "Back",
        style: TextStyle(color: Color(0XFFE2BE7F)),
      ),
      next: const Text(
        "Next",
        style: TextStyle(color: Color(0XFFE2BE7F)),
      ),
      done: const Text(
        "Done",
        style: TextStyle(
          color: Color(0XFFE2BE7F),
          fontWeight: FontWeight.w700,
        ),
      ),
      onDone: () {
        Navigator.of(context).pushNamed(AppRoutes.homeRoute);
      },
      dotsDecorator: DotsDecorator(
        size: const Size.square(10.0),
        activeSize: const Size(20.0, 10.0),
        activeColor: Color(0xFFE2BE7F),
        color: Color(0xFF202020),
        spacing: const EdgeInsets.symmetric(horizontal: 3.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25.0),
        ),
      ),
    );
  }
}