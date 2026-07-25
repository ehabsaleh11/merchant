import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'routes.dart';
import 'core/constants.dart';
import 'core/theme.dart';
import 'core/theme_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();

  // Register the theme controller globally so any screen can access it.
  Get.put(ThemeController());

  await Supabase.initialize(
    url: AppConstants.supabaseUrl,
    anonKey: AppConstants.supabaseAnonKey,
  );

  runApp(MerchantApp());
}

class MerchantApp extends StatelessWidget {
  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        designSize: Size(360, 690), // حجم التصميم الأساسي اللي اعتمدت عليه
        minTextAdapt: true,
        builder: (context, child) {
          return GetMaterialApp(
            title: 'Merchant App',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeController.themeMode,
            initialRoute: Routes.splash,
            getPages: AppPages.pages,
            debugShowCheckedModeBanner: false,
          );
        });
  }
}
