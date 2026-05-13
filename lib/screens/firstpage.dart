import 'package:chatapp/screens/SignorLogScreen.dart';
import 'package:flutter/material.dart';
import 'package:animated_splash_screen/animated_splash_screen.dart';

class Firstpage extends StatelessWidget {
  const Firstpage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: Image.asset("images/Logo -uihut.png"),
      nextScreen: Signorlogscreen(),
      backgroundColor: Colors.white,
      animationDuration: Duration(seconds: 1),
      splashTransition: SplashTransition.fadeTransition,
    );
  }
}
