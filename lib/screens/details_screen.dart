import 'package:abu_talhaj/const/all_colors.dart';
import 'package:abu_talhaj/screens/payment_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsScreen extends StatefulWidget {
  final String images;
  final String title;
  final String text;
  final String subtitle;
  final String rating;
  DetailsScreen({
    super.key,
    required this.images,
    required this.title,
    required this.text,
    required this.subtitle,
    required this.rating,
  });

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  double spicyValue = 0.5;
  int portion = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AllColors.whiteColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 40.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back, color: Colors.black),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.search, color: Colors.black),
                ),
              ],
            ),
            SizedBox(height: 40.h),
            Container(
              // height: 200.h,
              width: double.infinity,
              child: Column(
                children: [
                  Image.asset(
                    widget.images,
                    height: 300.h,
                    width: double.infinity,
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.star_rate, color: Colors.deepOrange),
                      SizedBox(width: 8.w),
                      Text(widget.rating),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    widget.subtitle,
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40.h),
            Row(
              children: [
                Container(
                  child: Column(
                    children: [
                      Text("Spicy", style: TextStyle(color: Colors.black54)),
                      Slider(
                        value: spicyValue,
                        min: 0,
                        max: 1,
                        activeColor: Colors.red,
                        onChanged: (value) {
                          setState(() {
                            spicyValue = value;
                          });
                        },
                      ),
                      Row(
                        children: [
                          Text("Mild", style: TextStyle(color: Colors.green)),
                          SizedBox(width: 100.w),
                          Text("Hot", style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  child: Column(
                    children: [
                      Text("Portion", style: TextStyle(color: Colors.black54)),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          SizedBox(width: 60.w),
                          Container(
                            height: 40.h,
                            width: 50.w,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: TextButton(
                              onPressed: () {},
                              child: Icon(Icons.remove, color: Colors.white),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Text(portion.toString()),
                          SizedBox(width: 10.w),
                          Container(
                            height: 40.h,
                            width: 50.w,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: TextButton(
                              onPressed: () {},
                              child: Icon(Icons.add, color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 50.h),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    child: Text(
                      "\$${8.24.toString()}",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AllColors.primaryColor,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PaymentScreen(),
                        ),
                      );
                    },
                    child: Text(
                      "ORDER NOW",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AllColors.secondaryColor,
                      padding: EdgeInsets.symmetric(horizontal: 80),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
