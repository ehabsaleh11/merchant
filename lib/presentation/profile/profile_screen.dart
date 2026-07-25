import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:merchant_app/core/SecureStorageService.dart';
import 'package:merchant_app/core/theme_controller.dart';
import 'package:merchant_app/presentation/auth/login_screen.dart';
import 'package:merchant_app/presentation/profile/ProfileController.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileController controller = Get.put(ProfileController());
  final ThemeController themeController = Get.find<ThemeController>();

  ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final isDark = themeController.isDark;
      final user = controller.user.value;

      // Figma "Merchant Core" palette
      final Color primary = isDark ? Color(0xFFB7C4FF) : Color(0xFF003EC7);
      final Color primaryContainer =
          isDark ? Color(0xFF0052FF) : Color(0xFF0052FF);
      final Color onPrimary = Colors.white;
      final Color surfaceLowest =
          isDark ? Color(0xFF2D3133) : Color(0xFFFFFFFF);
      final Color secondary = isDark ? Color(0xFFB7C8E1) : Color(0xFF565E74);
      final Color onSurface = isDark ? Color(0xFFEFF1F3) : Color(0xFF191C1E);
      final Color onSurfaceVariant =
          isDark ? Color(0xFFC3C5D9) : Color(0xFF434656);
      final Color outlineVariant =
          isDark ? Color(0xFF434656) : Color(0xFFC3C5D9);
      final Color bg = isDark ? Color(0xFF1B263B) : Color(0xFFF8FAFC);

      return Scaffold(
        backgroundColor: bg,
        body: SingleChildScrollView(
          child: Column(
            children: [
              // ---------- Top App Bar (glass) ----------
              Container(
                padding: EdgeInsets.only(
                    top: MediaQuery.of(context).padding.top + 8.h),
                decoration: BoxDecoration(
                  color: isDark
                      ? Colors.white.withOpacity(0.06)
                      : Colors.white.withOpacity(0.8),
                  border: Border(
                    bottom: BorderSide(
                        color: outlineVariant.withOpacity(0.3), width: 1),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.arrow_back,
                              color: primary, size: 22.sp),
                          onPressed: () => Get.back(),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          "Merchant Profile",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                            color: onSurface,
                            letterSpacing: -0.01,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        IconButton(
                          icon: Icon(Icons.map_outlined,
                              color: secondary, size: 22.sp),
                          tooltip: 'Open in Google Maps',
                          onPressed: controller.openMap,
                        ),
                        IconButton(
                          icon: Icon(Icons.settings_outlined,
                              color: secondary, size: 22.sp),
                          tooltip: 'Settings',
                          onPressed: () => Get.toNamed('/settings'),
                        ),
                        logOut(isDark),
                      ],
                    ),
                  ],
                ),
              ),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    SizedBox(height: 32.h),

                    // ---------- Profile Identity ----------
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          padding: EdgeInsets.all(4.w),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border:
                                Border.all(color: primaryContainer, width: 2),
                            color: surfaceLowest,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.12),
                                blurRadius: 12,
                                offset: Offset(0, 6),
                              ),
                            ],
                          ),
                          child: CircleAvatar(
                            radius: 48.r,
                            backgroundColor: surfaceLowest,
                            backgroundImage:
                                (user?.storeImage.isNotEmpty ?? false)
                                    ? NetworkImage(user!.storeImage)
                                    : null,
                            child: (user?.storeImage.isNotEmpty ?? false)
                                ? null
                                : Icon(Icons.person,
                                    size: 52.r, color: primary),
                          ),
                        ),
                        Positioned(
                          bottom: 2.h,
                          right: 2.h,
                          child: Container(
                            width: 26.r,
                            height: 26.r,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: primary,
                              border:
                                  Border.all(color: surfaceLowest, width: 2),
                            ),
                            child: Icon(Icons.verified,
                                color: onPrimary, size: 16.r),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      user?.name ?? "",
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: onSurface,
                        letterSpacing: -0.01,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      user?.phone ?? "",
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: secondary,
                      ),
                    ),

                    SizedBox(height: 32.h),

                    // ---------- Key Metrics Row ----------
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      decoration: BoxDecoration(
                        color: surfaceLowest,
                        borderRadius: BorderRadius.circular(12.r),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x0F172A)
                                .withOpacity(isDark ? 0.3 : 0.05),
                            blurRadius: 20,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          _metric(
                            Icons.star_rounded,
                            "${user?.rating ?? 0.0}",
                            "Rating",
                            primary,
                            secondary,
                            isDark,
                          ),
                          _dividerV(outlineVariant),
                          _metric(
                            Icons.storefront_outlined,
                            user?.category_name.isNotEmpty == true
                                ? user!.category_name
                                : "—",
                            "Category",
                            onSurfaceVariant,
                            secondary,
                            isDark,
                          ),
                          _dividerV(outlineVariant),
                          _metric(
                            Icons.circle,
                            "Active",
                            "Status",
                            Colors.green,
                            secondary,
                            isDark,
                            dot: true,
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 40.h),

                    // ---------- Store Details ----------
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "STORE DETAILS",
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: secondary,
                          letterSpacing: 0.05,
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Column(
                      children: [
                        _infoTile(
                            Icons.badge_outlined,
                            "Store Name",
                            user?.storeName ?? "",
                            primary,
                            secondary,
                            onSurface,
                            isDark),
                        SizedBox(height: 16.h),
                        _infoTile(
                            Icons.category_outlined,
                            "Business Category",
                            user?.category_name ?? "",
                            primary,
                            secondary,
                            onSurface,
                            isDark),
                        SizedBox(height: 16.h),
                        _infoTile(
                            Icons.event_available_outlined,
                            "Merchant Since",
                            "Oct 2021",
                            primary,
                            secondary,
                            onSurface,
                            isDark),
                        SizedBox(height: 16.h),
                        _infoTile(
                            Icons.fingerprint_outlined,
                            "Merchant ID",
                            "MID-992033481",
                            primary,
                            secondary,
                            onSurface,
                            isDark),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    _infoTile(
                        Icons.location_on_outlined,
                        "Business Address",
                        user?.store_address ?? "",
                        primary,
                        secondary,
                        onSurface,
                        isDark),

                    SizedBox(height: 40.h),

                    // ---------- Actions ----------
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => Get.toNamed('/settings'),
                            icon: Icon(Icons.edit_outlined,
                                color: onPrimary, size: 20.sp),
                            label: Padding(
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              child: Text("Edit Profile",
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: onPrimary)),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primary,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r)),
                              elevation: 3,
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            icon: Icon(Icons.share_outlined,
                                color: secondary, size: 20.sp),
                            label: Padding(
                              padding: EdgeInsets.symmetric(vertical: 14.h),
                              child: Text("Share Link",
                                  style: TextStyle(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: secondary)),
                            ),
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: outlineVariant),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r)),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 32.h),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _metric(IconData icon, String value, String label, Color valueColor,
      Color labelColor, bool isDark,
      {bool dot = false}) {
    return Expanded(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (dot) ...[
                Container(
                  width: 6.r,
                  height: 6.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: valueColor,
                  ),
                ),
                SizedBox(width: 4.w),
              ] else
                Icon(icon, color: valueColor, size: 18.sp),
              SizedBox(width: 4.w),
              Flexible(
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: valueColor,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: labelColor,
              letterSpacing: 0.05,
            ),
          ),
        ],
      ),
    );
  }

  Widget _dividerV(Color outlineVariant) {
    return Container(
      width: 1,
      height: 36.h,
      color: outlineVariant.withOpacity(0.3),
    );
  }

  Widget logOut(bool isDark) {
    return GestureDetector(
      onTap: () {
        Get.dialog(
          Center(
            child: AnimatedContainer(
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              width: 340.w,
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4A90E2), Color(0xFF007AFF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 20,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child:
                        Icon(Icons.logout, color: Colors.redAccent, size: 50),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    "Confirm Logout",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    "Are you sure you want to log out?",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16.sp, color: Colors.white70),
                  ),
                  SizedBox(height: 25.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Cancel Button
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => Get.back(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: 14.h, horizontal: 20.w),
                          ),
                          child: Text(
                            "No",
                            style: TextStyle(
                                color: Colors.blueAccent, fontSize: 16.sp),
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      // Confirm Button
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            await SecureStorageService.deleteUser();
                            Get.offAll(() => LoginScreen());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            padding: EdgeInsets.symmetric(
                                vertical: 14.h, horizontal: 20.w),
                          ),
                          child: Text(
                            "Yes",
                            style:
                                TextStyle(color: Colors.white, fontSize: 16.sp),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          barrierDismissible: true,
        );
      },
      child: Icon(Icons.logout, color: Colors.white),
    );
  }

  Widget _infoTile(IconData icon, String title, String value, Color iconColor,
      Color titleColor, Color valueColor, bool isDark) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2D3133) : const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0x0F172A).withOpacity(isDark ? 0.3 : 0.05),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, color: iconColor, size: 22.sp),
          ),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(color: titleColor, fontSize: 13.sp)),
                SizedBox(height: 4.h),
                Text(
                  value,
                  style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: valueColor),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
