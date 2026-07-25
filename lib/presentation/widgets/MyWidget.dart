import 'package:get/get.dart';

void showLoading([String? message]) {
  if (!Get.isSnackbarOpen) { // لو مفيش Snackbar مفتوح
    Get.snackbar(
      message ?? 'Loading...',
      '',
      showProgressIndicator: true,
      isDismissible: false,
      snackPosition: SnackPosition.BOTTOM,
      duration: Duration(seconds: 60),
    );
  }
}

void hideLoading() {
  if (Get.isSnackbarOpen) {
    Get.closeCurrentSnackbar();
  }
}