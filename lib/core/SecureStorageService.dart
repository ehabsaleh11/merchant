import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:merchant_app/data/models/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SecureStorageService {
  static const _storage = FlutterSecureStorage();

  static const String _userKey = 'user_data';

  /// Save UserModel as JSON String
  static Future<void> saveUser(UserModel user) async {
    final jsonString = jsonEncode(user.toMap());
    await _storage.write(key: _userKey, value: jsonString);
  }

  /// Read UserModel from storage
  static Future<UserModel?> getUser() async {
    final jsonString = await _storage.read(key: _userKey);
    if (jsonString == null) return null;

    final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
    return UserModel.fromMap(jsonMap);
  }

  /// Delete only user data
  static Future<void> deleteUser() async {
    await Supabase.instance.client.auth.signOut();

    await _storage.delete(key: _userKey);
  }

  /// Clear all secure storage (Be careful)
  static Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}
