import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

 import '../models/user_model.dart';

class AuthRepository {
   final supabase = Supabase.instance.client;
  Future<UserModel?>login(String phone, String password) async {
    print("User input phone: '$phone'");

    final response = await supabase
        .from('vendor_auth')
        .select()
        .eq('phone', phone)
        .eq('password', password)
        .maybeSingle();
    print("Login response: $response");

    if (response == null) {
      Get.snackbar('خطأ', 'رقم الهاتف غير موجود');
      return null;
    }
    final response2 = await supabase
        .from('vendor')
        .select()
        .eq('phone', phone)
        .maybeSingle();
    if (response2 == null) {
      Get.snackbar('خطأ', 'المستخدم غير موجود');
      return null;
    }
    return UserModel.fromMap(response2);


  }

 }
