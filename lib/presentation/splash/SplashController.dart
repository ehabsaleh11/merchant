import 'package:get/get.dart';
import 'package:merchant_app/core/SecureStorageService.dart';
import 'package:merchant_app/data/models/user_model.dart';
import 'package:merchant_app/routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _checkUserStatus();
  }

  void _checkUserStatus() async {
    await Future.delayed(Duration(seconds: 3)); // مدة الـ Splash

    UserModel? user = await SecureStorageService.getUser();

    if (user != null) {
      // المستخدم موجود، اذهب للشاشة الرئيسية
      Get.offAllNamed(Routes.main); // Go to Home
    } else {
      // المستخدم غير موجود، اذهب لشاشة تسجيل الدخول
      Get.offAllNamed(Routes.login); // Go to Home
    }
  }
}
