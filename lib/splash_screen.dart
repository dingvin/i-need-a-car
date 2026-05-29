import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ineedacar/login_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(
        Duration(
          seconds: 3,
        ), () {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => LoginScreen(),
          ));
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
            width: MediaQuery.of(context).size.width,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/icons/App Logo.png'),
                Text(
                  'I NEED A CAR',
                  style: GoogleFonts.eczar(color: Colors.black, fontSize: 30),
                ),
                Text(
                  'Find Your Dream Cars',
                  style: GoogleFonts.eczar(color: Colors.black, fontSize: 20),
                ),
                SizedBox(height: 60),
                CircularProgressIndicator(
                  color: Colors.blue.shade900,
                ),
              ],
            )));
  }
}
