import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeController extends GetxController {
  static const _key = 'theme_mode';
  final _box = GetStorage();

  // 0 = light, 1 = dark, 2 = system
  final RxInt mode = 0.obs;

  @override
  void onInit() {
    super.onInit();
    mode.value = _box.read(_key) ?? 1; // default to dark to match current look
  }

  bool get isDark => mode.value == 1;

  void setMode(int value) {
    mode.value = value;
    _box.write(_key, value);
    Get.changeThemeMode(_themeModeFromInt(value));
  }

  void toggleDark(bool dark) => setMode(dark ? 1 : 0);

  ThemeMode get themeMode => _themeModeFromInt(mode.value);

  ThemeMode _themeModeFromInt(int value) {
    switch (value) {
      case 0:
        return ThemeMode.light;
      case 1:
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }
}
