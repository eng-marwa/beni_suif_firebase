import 'dart:async';

import 'package:beni_suif_firebase/auth_service.dart';
import 'package:beni_suif_firebase/home.dart';
import 'package:beni_suif_firebase/home1.dart';
import 'package:flutter/material.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    _init();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text('Our App')));
  }

  void _init() {
    Timer(Duration(seconds: 3),() {
      if(AuthService.instance.currentUser()!=null){
        Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen(),));
      }else{
        Navigator.push(context, MaterialPageRoute(builder: (context) => MyHomePage(),));

      }
    },);
  }
}
