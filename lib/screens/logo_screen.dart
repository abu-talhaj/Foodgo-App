import 'dart:async';

import 'package:abu_talhaj/const/all_colors.dart';
import 'package:abu_talhaj/screens/bottom_nav_bar_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LogoScreen extends StatefulWidget {
  const LogoScreen({super.key});

  @override
  State<LogoScreen> createState() => _LogoScreenState();
}

class _LogoScreenState extends State<LogoScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => BottomNavBarScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AllColors.primaryColor,
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 90.h),
            Container(
              height: 400.h,
              width: double.infinity.w,
              child: Image.asset(
                "assets/image/png/Foodgo.png",
                height: 100.h,
                width: 80.w,
              ),
            ),
            SizedBox(height: 110.h),
            Row(
              children: [
                Positioned(
                  right: 500,
                  child: Container(
                    height: 400.h,
                    width: 150.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: AssetImage("assets/image/png/image 2.png"),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 450,
                  child: Container(
                    height: 400.h,
                    width: 200.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      image: DecorationImage(
                        image: AssetImage("assets/image/png/image 1.png"),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
