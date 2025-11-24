import 'package:abu_talhaj/const/all_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AllColors.whiteColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30.h),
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
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Order summary",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Order", style: TextStyle(color: Colors.black54)),
                      Text(
                        "\$${16.48.toString()}",
                        style: TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Taxes", style: TextStyle(color: Colors.black54)),
                      Text(
                        "\$${0.3.toString()}",
                        style: TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Delivery Fess",
                        style: TextStyle(color: Colors.black54),
                      ),
                      Text(
                        "\$${1.5.toString()}",
                        style: TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Divider(color: Colors.brown),
                  SizedBox(height: 10.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total : ", style: TextStyle(color: Colors.black)),
                      Text(
                        "\$${18.19.toString()}",
                        style: TextStyle(color: Colors.black),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Estimated delivery time : ",
                        style: TextStyle(color: Colors.black),
                      ),
                      Text(
                        "\$${1.5.toString()}",
                        style: TextStyle(color: Colors.black),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 50.h),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Payment methods",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Container(
                    height: 80.h,
                    width: 420.w,
                    decoration: BoxDecoration(
                      color: AllColors.secondaryColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      leading: Image.asset("assets/image/png/card.png"),
                      title: Text(
                        "Credit card",
                        style: TextStyle(color: Colors.white),
                      ),
                      subtitle: Text(
                        "3586 **** **** 0962",
                        style: TextStyle(color: Colors.white38),
                      ),
                      trailing: Icon(
                        Icons.data_saver_on_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Container(
                    height: 80.h,
                    width: 420.w,
                    decoration: BoxDecoration(
                      color: AllColors.lightGrayColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ListTile(
                      leading: Image.asset("assets/image/png/cardc.png"),
                      title: Text(
                        "Debit Card",
                        style: TextStyle(color: Colors.white),
                      ),
                      subtitle: Text(
                        "3586 **** **** 0962",
                        style: TextStyle(color: Colors.white38),
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Row(
                    children: [
                      Icon(Icons.check_box, color: AllColors.primaryColor),
                      SizedBox(width: 10.w),
                      Text(
                        "Save card details for future payments",
                        style: TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 120.h),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text(
                        "Total price",
                        style: TextStyle(color: Colors.black54),
                      ),
                      Text(
                        "\$  ${18.19}",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      viewDialouge(context);
                    },
                    child: Text(
                      "Pay Now",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AllColors.secondaryColor,
                      padding: EdgeInsets.symmetric(
                        horizontal: 70,
                        vertical: 15,
                      ),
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

  viewDialouge(context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Center(
          child: SingleChildScrollView(
            child: AlertDialog(
              content: Column(
                children: [
                  Icon(
                    Icons.check_circle_rounded,
                    color: AllColors.primaryColor,
                    size: 70,
                  ),
                  Text(
                    "Success !",
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.bold,
                      color: AllColors.primaryColor,
                    ),
                  ),
                  Text(
                    "Your payment was successful.",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                  Text(
                    "A receipt for this purchase has",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                  Text(
                    " been sent to your email.",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black54,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(
                      "Go Back",
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AllColors.primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
