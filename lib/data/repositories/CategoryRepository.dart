import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:merchant_app/core/SecureStorageService.dart';
import 'package:merchant_app/data/models/CategoryModel.dart';

import '../supabase_client.dart';

class CategoryRepository {
  final client = SupabaseClientInstance.client;

  Future<List<CategoryModel>> getCategories() async {
    final currentUser = await SecureStorageService.getUser();
    final response = await client
        .from('product_categories')
        .select()
        .eq('vendor_id', currentUser?.id ?? "");

    final data = response as List;
    return data.map((e) => CategoryModel.fromMap(e)).toList();
  }

  Future<void> addCategory(String name, String icon) async {
    final currentUser = await SecureStorageService.getUser();

    try {
      await client.from('product_categories').insert({
        'category_name': name,
        'icon': icon,
        'vendor_id': currentUser?.id ?? "",
      });

      Future.delayed(Duration(milliseconds: 200), () {
        Get.snackbar("Success", "Category added successfully",
            backgroundColor: Colors.green, colorText: Colors.white);
      });
    } catch (e) {
      Future.delayed(Duration(milliseconds: 200), () {
        Get.snackbar("Error", e.toString(),
            backgroundColor: Colors.red, colorText: Colors.white);
      });
    }
  }
}
