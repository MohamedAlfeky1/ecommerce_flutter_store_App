import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:e_coemmerce/core/resources/app_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'account/Account.dart';
import 'cart/Cart.dart';
import 'home/Home.dart';

class HomeNav extends StatefulWidget {
  const HomeNav({super.key});

  @override
  State<HomeNav> createState() => _HomeNavState();
}

class _HomeNavState extends State<HomeNav> {
  final GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      const Home(),
      const Cart(),
      const Account(),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: CurvedNavigationBar(
        color: Color(0xff001F3F),

        key: _bottomNavigationKey,
        index: 0,
        items: const <Widget>[
          Icon(Icons.home, size: 25, color: Colors.white,),
          Icon(Icons.shopping_cart_outlined, size: 25 , color: Colors.white,),
          Icon(Icons.person_2_outlined, size: 25, color: Colors.white,),
        ],

        buttonBackgroundColor: Color(0xffFFA599),
        backgroundColor: Colors.white,
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 600),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        letIndexChange: (index) => true,
      ),

    );
  }
}
