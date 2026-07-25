import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:merchant_app/presentation/MainScreen/MainScreen.dart';
import 'package:merchant_app/presentation/home/homeController.dart';

void showSnack(String message, {bool isError = false}) {
  Get.snackbar(
    isError ? 'Error' : 'Success',
    message,
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: isError ? Colors.red : Colors.green,
    colorText: Colors.white,
  );
}

void resetApp(){
  // ===== إعادة فتح صفحة الهوم مع إعادة تحميل البيانات =====
  var homeController = Get.find<HomeController>();
  homeController.fetchCategories();
  homeController.fetchProducts();
  homeController.fetchOffers();

  // الرجوع للصفحة الرئيسية
  Get.offAll(() =>MainScreen());
}