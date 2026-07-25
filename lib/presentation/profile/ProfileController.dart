import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:merchant_app/core/SecureStorageService.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileController extends GetxController {
  final AuthRepository repository = AuthRepository();

  void openMap() {
    print("user.value?.location_lat ${user.value?.location_lat}");

    final url =
        "https://www.google.com/maps/search/?api=1&query=${user.value?.location_lat},${user.value?.location_lng}";
    launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  Future<UserModel?> getUser() async {
    final currentUser = await SecureStorageService.getUser();
    return currentUser;
  }

  var user = Rxn<UserModel>();

  @override
  void onInit() {
    super.onInit();
    loadUser();
  }

  void loadUser() async {
    final currentUser = await getUser();
    if (currentUser != null) {
      user.value = currentUser;
    }
  }
}
