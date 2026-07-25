import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:merchant_app/core/app_colors.dart';
import 'package:merchant_app/core/theme_controller.dart';

class SettingsScreen extends StatelessWidget {
  final ThemeController themeController = Get.find();

  SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isDark = themeController.isDark;

      return Scaffold(
        appBar: AppBar(
          title: Text('Settings', style: GoogleFonts.cairo()),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.back(),
          ),
        ),
        body: ListView(
          padding: EdgeInsets.all(16.w),
          children: [
            // Appearance section
            _sectionTitle('Appearance'),
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface(isDark),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Obx(() => SwitchListTile(
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
                    title: Text(
                      'Dark Mode',
                      style: GoogleFonts.cairo(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.text(isDark),
                      ),
                    ),
                    subtitle: Text(
                      'Use a dark color scheme across the app',
                      style: GoogleFonts.cairo(
                        fontSize: 13.sp,
                        color: AppColors.textSecondary(isDark),
                      ),
                    ),
                    secondary: Icon(
                      themeController.isDark
                          ? Icons.dark_mode_rounded
                          : Icons.light_mode_rounded,
                      color: AppColors.brand,
                    ),
                    value: themeController.isDark,
                    activeColor: AppColors.brand,
                    onChanged: (value) => themeController.toggleDark(value),
                  )),
            ),
            SizedBox(height: 16.h),

            // Theme mode options
            _sectionTitle('Theme Preference'),
            Container(
              decoration: BoxDecoration(
                color: AppColors.surface(isDark),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Obx(() => Column(
                    children: [
                      _modeTile('Light', Icons.light_mode_rounded, 0, isDark),
                      const Divider(height: 1),
                      _modeTile('Dark', Icons.dark_mode_rounded, 1, isDark),
                      const Divider(height: 1),
                      _modeTile('System', Icons.settings_brightness_rounded, 2,
                          isDark),
                    ],
                  )),
            ),
          ],
        ),
      );
    });
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 10.h),
      child: Text(
        title,
        style: GoogleFonts.cairo(
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
          color: AppColors.brand,
        ),
      ),
    );
  }

  Widget _modeTile(String label, IconData icon, int value, bool isDark) {
    final selected = themeController.mode.value == value;
    return ListTile(
      leading: Icon(icon, color: AppColors.brand),
      title: Text(
        label,
        style: GoogleFonts.cairo(
          fontSize: 15.sp,
          color: AppColors.text(isDark),
        ),
      ),
      trailing: selected
          ? Icon(Icons.check_circle_rounded, color: AppColors.brand)
          : null,
      onTap: () => themeController.setMode(value),
    );
  }
}
