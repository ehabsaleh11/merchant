import 'package:get/get.dart';
import 'package:merchant_app/presentation/MainScreen/MainScreen.dart';
import 'package:merchant_app/presentation/product_details/ProductDetailsScreen.dart';
import 'package:merchant_app/presentation/splash/SplashScreen.dart';
import 'presentation/auth/login_screen.dart';
import 'presentation/home/home_screen.dart';
import 'presentation/add_product/add_product_screen.dart';
import 'presentation/offers/offers_screen.dart';
import 'presentation/profile/profile_screen.dart';
import 'package:merchant_app/presentation/settings/settings_screen.dart';

class Routes {
  static const login = '/login';
  static const home = '/home';
  static const addProduct = '/add-product';
  static const offers = '/offers';
  static const profile = '/profile';
  static const productDetails = '/product-details';
  static const splash = '/splash';
  static const main = '/main';
  static const settings = '/settings';
}

class AppPages {
  static final pages = [
    GetPage(name: Routes.login, page: () => LoginScreen()),
    GetPage(name: Routes.home, page: () => HomeScreen()),
    GetPage(name: Routes.addProduct, page: () => AddProductScreen()),
    GetPage(name: Routes.offers, page: () => OffersScreen()),
    GetPage(name: Routes.profile, page: () => ProfileScreen()),
    GetPage(name: Routes.splash, page: () => SplashScreen()),
    GetPage(name: Routes.main, page: () => MainScreen()),
    GetPage(name: Routes.settings, page: () => SettingsScreen()),
  ];
}
