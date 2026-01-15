import 'package:e_coemmerce/features/home_nav/home_nav.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../../core/resources/cache_helper.dart';
import '../auth/login/login.dart';
import '../home_nav/home/Home.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Future.delayed( Duration(seconds: 5), () {
      if (!mounted) return;
      CacheHelper.getToken().then((value) {
        if (value != null) {
          Navigator.of(context)
              .pushReplacement(MaterialPageRoute(builder: (context) =>  Login()));
        } else {
          Navigator.of(context)
              .pushReplacement(MaterialPageRoute(builder: (context) =>  HomeNav()));
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Lottie.asset("assets/json/mobile_shopping.json",
        height: 250
        ),
      ),
    );
  }
}
