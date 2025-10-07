import 'dart:async';
import 'package:flutter/material.dart';
import 'package:prescription_richard_herman/MainPage.dart';
import 'package:prescription_richard_herman/Signin.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

//    var instance = getInstance();
    Timer(Duration(seconds: 4), () {
      Navigator.of(context).push(MaterialPageRoute(
          builder: (BuildContext context) => MainPage()));
    });
  }

  getInstance() async {
    return await SharedPreferences.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: Image.asset("assets/logo.png")),
    );
  }
}
