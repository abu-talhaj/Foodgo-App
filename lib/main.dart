import 'package:abu_talhaj/screens/bottom_nav_bar_screen.dart';
import 'package:abu_talhaj/screens/logo_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      splitScreenMode: true,
      minTextAdapt: true,
      designSize: Size(430, 932),
      builder: (context, child) {
        return MaterialApp(home: child);
      },
      // child: BottomNavBarScreen(),
      child: LogoScreen(),
    );
  }
}
