import 'package:flutter/material.dart';
import 'package:ineedacar/splash_screen.dart';

void main() {
  runApp(INeedACar());
}

class INeedACar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'I Need A Car',
      home: SplashScreen(),
    );
  }
}
