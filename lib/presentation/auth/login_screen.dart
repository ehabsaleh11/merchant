import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:merchant_app/core/SecureStorageService.dart';
import 'package:merchant_app/core/app_colors.dart';
import 'package:merchant_app/core/theme_controller.dart';
import '../../data/repositories/auth_repository.dart';
import '../../core/helpers.dart';
import '../../routes.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final AuthRepository repository = AuthRepository();

  // Secure storage (يستخدم للتخزين الآمن)
  final FlutterSecureStorage secureStorage = const FlutterSecureStorage();

  Future<void> login() async {
    final user = await repository.login(
      phoneController.text.trim(),
      passwordController.text.trim(),
    );

    if (user != null) {
      // ---- 🟢 تخزين جميع البيانات بشكل آمن ----
      await SecureStorageService.saveUser(user);

      showSnack("Login Successful");

      Get.offAllNamed(Routes.main); // Go to Home
    } else {
      showSnack("Invalid credentials", isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();
    return Obx(() {
      final isDark = themeController.isDark;
      // On light mode the brand gradient is still used, but the card becomes
      // a solid white surface with dark text for readability.
      final cardColor = isDark
          ? Colors.white.withOpacity(0.15)
          : Colors.white.withOpacity(0.92);
      final onCard = isDark ? Colors.white : const Color(0xFF1B263B);
      final onCardSoft = isDark ? Colors.white70 : Colors.grey[700]!;

      return Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF00bbff), // فاتح جدًا
                Color(0xFF0099dd), // فاتح متوسط
                Color(0xFF0078aa), // متوسط
                Color(0xFF00567a), // غامق متوسط
                Color(0xFF00334a), // غامق جدًا
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Container(
                  padding: EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.15),
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Icon
                      Container(
                        padding: EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white.withOpacity(0.20)
                              : AppColors.brand.withOpacity(0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.lock_outline_rounded,
                          color: isDark ? Colors.white : AppColors.brand,
                          size: 45,
                        ),
                      ),

                      SizedBox(height: 25),

                      Text(
                        "Welcome Back!",
                        style: TextStyle(
                          color: onCard,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        "Login to continue",
                        style: TextStyle(
                          color: onCardSoft,
                          fontSize: 16,
                        ),
                      ),

                      SizedBox(height: 35),

                      // Phone
                      TextField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        style: TextStyle(color: onCard),
                        decoration: InputDecoration(
                          labelText: 'Phone Number',
                          labelStyle: TextStyle(color: onCardSoft),
                          prefixIcon: Icon(Icons.phone, color: onCardSoft),
                          filled: true,
                          fillColor: isDark
                              ? Colors.white.withOpacity(0.10)
                              : Colors.grey.withOpacity(0.08),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(
                                color: isDark
                                    ? Colors.white54
                                    : Colors.grey.shade300),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(color: Colors.yellowAccent),
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      // Password
                      TextField(
                        controller: passwordController,
                        obscureText: true,
                        style: TextStyle(color: onCard),
                        decoration: InputDecoration(
                          labelText: 'Password',
                          labelStyle: TextStyle(color: onCardSoft),
                          prefixIcon: Icon(Icons.lock, color: onCardSoft),
                          filled: true,
                          fillColor: isDark
                              ? Colors.white.withOpacity(0.10)
                              : Colors.grey.withOpacity(0.08),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(
                                color: isDark
                                    ? Colors.white54
                                    : Colors.grey.shade300),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(color: Colors.yellowAccent),
                          ),
                        ),
                      ),

                      SizedBox(height: 30),

                      // Login Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: login,
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 15),
                            backgroundColor: Color(0xFFF7C600),
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 6,
                          ),
                          child: Text(
                            "Login",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 15),

                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Forgot your password?",
                          style: TextStyle(color: onCardSoft),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
