
import 'package:abu_talhaj/const/all_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  TextEditingController nameClt = TextEditingController();
  TextEditingController emailClt = TextEditingController();
  TextEditingController addressClt = TextEditingController();
  TextEditingController passClt = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    nameClt.dispose();
    emailClt.dispose();
    addressClt.dispose();
    passClt.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AllColors.primaryColor,
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                flex: 1,
                child: Container(
                  decoration: BoxDecoration(color: AllColors.primaryColor),
                ),
              ),
              Expanded(
                flex: 4,
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(25),
                          topRight: Radius.circular(25),
                        ),
                        color: AllColors.whiteColor,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: SingleChildScrollView(
                          physics: BouncingScrollPhysics(),
                          child: Column(
                            children: [
                              SizedBox(height: 120.h),
                              TextFormField(
                                controller: nameClt,
                                style: TextStyle(color: AllColors.whiteColor),
                                decoration: InputDecoration(
                                  hintText: "Enter your name",
                                  labelText: "Name",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20.h),
                              TextFormField(
                                controller: emailClt,
                                style: TextStyle(color: AllColors.whiteColor),
                                decoration: InputDecoration(
                                  hintText: "Enter your email",
                                  labelText: "Email",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20.h),
                              TextFormField(
                                controller: addressClt,
                                style: TextStyle(color: AllColors.whiteColor),
                                decoration: InputDecoration(
                                  hintText: "Enter your current location",
                                  labelText: "Address",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20.h),
                              TextFormField(
                                obscureText: true,
                                controller: nameClt,
                                style: TextStyle(color: Colors.black),
                                decoration: InputDecoration(
                                  hintText: "Enter your password",
                                  labelText: "Password",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20.h),
                              Divider(color: Colors.brown),
                              SizedBox(height: 20.h),
                              ListTile(
                                title: Text(
                                  "Payment Details",
                                  style: TextStyle(color: Colors.black54),
                                ),
                                trailing: Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.black54,
                                ),
                              ),
                              ListTile(
                                title: Text(
                                  "Order history",
                                  style: TextStyle(color: Colors.black54),
                                ),
                                trailing: Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.black54,
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  ElevatedButton(
                                    onPressed: () {},
                                    child: Row(
                                      children: [
                                        Text(
                                          "Edit Profile",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                        SizedBox(width: 15.w),
                                        Icon(
                                          Icons.edit_calendar_outlined,
                                          color: AllColors.whiteColor,
                                        ),
                                      ],
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AllColors.primaryColor,
                                    ),
                                  ),
                                  ElevatedButton(
                                    onPressed: () {},
                                    child: Row(
                                      children: [
                                        Text(
                                          "Logout",
                                          style: TextStyle(
                                            color: AllColors.primaryColor,
                                          ),
                                        ),
                                        SizedBox(width: 15.w),
                                        Icon(
                                          Icons.logout_outlined,
                                          color: AllColors.primaryColor,
                                        ),
                                      ],
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AllColors.whiteColor,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 70,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            top: 90,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: EdgeInsets.all(4),
                height: 110.h,
                width: 110.h,
                decoration: BoxDecoration(
                  border: Border.all(width: 6.w, color: Colors.white),
                  // shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage("assets/image/png/photo.png"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
