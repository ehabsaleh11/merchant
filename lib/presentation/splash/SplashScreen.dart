import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:merchant_app/core/SecureStorageService.dart';
import 'package:merchant_app/presentation/MainScreen/MainScreen.dart';
import 'package:merchant_app/presentation/auth/login_screen.dart';
import 'dart:async';

import 'package:merchant_app/presentation/home/home_screen.dart';


class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkUserStatus();
  }

  // هذه الدالة تتحقق من حالة المستخدم
  void _checkUserStatus() async {
    // تأخير 3 ثواني لإظهار الـ Splash Screen
    await Future.delayed(Duration(seconds: 3));

    bool isLoggedIn = await _getUserLoginStatus();

    if (isLoggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    }
  }

   Future<bool> _getUserLoginStatus() async {
    SecureStorageService.getUser();
    return await SecureStorageService.getUser() !=null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Color(0xFF00567C),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/images/icon_logo.png',),
              SizedBox(height: 5.h),
              // CircularProgressIndicator(color: Colors.white),
              Text(
                "Kafrkella Store",
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.2,
                  fontFamily: 'Cairo',
                ),
              ),
              Text(
                "Smart Shopping",
                style: TextStyle(
                  fontSize: 20,                  // حجم الخط كبير كعنوان
                  fontWeight: FontWeight.bold,   // خط تقيل وواضح
                  color: Colors.white,           // أبيض لو الخلفية غامقة
                   fontFamily: 'Roboto',           // اختياري: نوع الخط
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}
