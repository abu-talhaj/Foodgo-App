import 'dart:async';

import 'package:abu_talhaj/const/all_colors.dart';
import 'package:abu_talhaj/screens/favourite_screen.dart';
import 'package:abu_talhaj/screens/home_screen.dart';
import 'package:abu_talhaj/screens/logo_screen.dart';
import 'package:abu_talhaj/screens/profile_screen.dart';
import 'package:abu_talhaj/screens/text_screen.dart';
import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavBarScreen extends StatefulWidget {
  const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {

  List<IconData> icons = [
    Icons.home,
    Icons.person,
    Icons.message,
    Icons.favorite,
  ];

  List<Widget> screen = [
    HomeScreen(),
    ProfileScreen(),
    TextScreen(),
    FavouriteScreen(),
  ];
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: AllColors.primaryColor,
        shape: CircleBorder(),
        child: Icon(Icons.add, color: AllColors.whiteColor),
        onPressed: () {},
      ),
      bottomNavigationBar: AnimatedBottomNavigationBar(
        icons: icons,
        activeIndex: currentIndex,
        backgroundColor: AllColors.primaryColor,
        notchSmoothness: NotchSmoothness.softEdge,
        gapLocation: GapLocation.center,
        inactiveColor: AllColors.whiteColor.withValues(alpha: 0.6),
        activeColor: AllColors.whiteColor,
        onTap: (Value) {
          setState(() {
            currentIndex = Value;
          });
        },
      ),
      body: screen[currentIndex],
    );
  }
}
