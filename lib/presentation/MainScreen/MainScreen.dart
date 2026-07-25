import 'package:convex_bottom_bar/convex_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:merchant_app/core/app_colors.dart';
import 'package:merchant_app/core/theme_controller.dart';
import 'package:merchant_app/presentation/add_product/add_product_screen.dart';
import 'package:merchant_app/presentation/home/home_screen.dart';
import 'package:merchant_app/presentation/offers/offers_screen.dart';
import 'package:merchant_app/presentation/profile/profile_screen.dart';

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int currentIndex = 0;
  List<int> pageHistory = [];
  DateTime? lastBackPressed;

  final List<Widget> pages = [
    HomeScreen(),
    AddProductScreen(),
    OffersScreen(),
    ProfileScreen(),
  ];

  Future<bool> onWillPop() async {
    if (pageHistory.isNotEmpty) {
      setState(() {
        currentIndex = pageHistory.removeLast();
      });
      return false;
    }

    DateTime now = DateTime.now();
    if (lastBackPressed == null ||
        now.difference(lastBackPressed!) > Duration(seconds: 2)) {
      lastBackPressed = now;
      Get.snackbar('Exit', 'Press back again to exit',
          snackPosition: SnackPosition.BOTTOM);
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();
    return Obx(() {
      final isDark = themeController.isDark;
      return WillPopScope(
        onWillPop: onWillPop,
        child: SafeArea(
          child: Scaffold(
            body: IndexedStack(
              index: currentIndex,
              children: pages,
            ),
            bottomNavigationBar: Container(
                decoration: BoxDecoration(
                  color: AppColors.surface(isDark),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, -2))
                  ],
                ),
                child: ConvexAppBar(
                  style: TabStyle
                      .reactCircle, // أفضل تأثير حديث مع دائرة حول الايقونة
                  backgroundColor: AppColors.surface(isDark), // خلفية نظيفة
                  activeColor:
                      AppColors.accent(isDark), // لون الايقونة والنص المختار
                  color: isDark
                      ? Colors.white70
                      : Colors.grey[600]!, // لون الايقونات غير المختارة
                  elevation: 12, // ظلال قوية لإحساس بالعمق
                  curveSize: 100, // حجم الانحناء في المنتصف
                  height: 65, // ارتفاع المينو
                  top: -10, // ارفع المينو شوية لو تحب تأثير floating
                  items: [
                    TabItem(icon: Icons.home, title: 'Home'),
                    TabItem(icon: Icons.add, title: 'Add'),
                    TabItem(icon: Icons.local_offer, title: 'Offers'),
                    TabItem(icon: Icons.person, title: 'Profile'),
                  ],
                  initialActiveIndex: currentIndex,
                  onTap: (int i) {
                    setState(() => currentIndex = i);
                  },
                )),
          ),
        ),
      );
    });
  }
}
