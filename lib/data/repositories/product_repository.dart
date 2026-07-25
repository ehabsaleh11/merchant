import 'dart:io';
import 'package:merchant_app/core/SecureStorageService.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../supabase_client.dart';
import '../models/product_model.dart';
import 'package:uuid/uuid.dart';

class ProductRepository {
  final client = SupabaseClientInstance.client;

  /// جلب المنتجات مع فلتر حسب الفئة أو البحث
  Future<List<ProductModel>> getProducts({
    String? category,
    String? search,
    int limit = 10,
    int offset = 0,
  }) async {
    final currentUser = await SecureStorageService.getUser();
    if (currentUser?.id == null) return [];

    try {
      dynamic query = client.from('products').select();

      // دايمًا نفلتر بالـ vendor_id (مهم جدًا)
      query = query.eq('vendor_id', currentUser!.id!);

      // الفلترة بالكاتيجوري بس لو مش "All" ومش فاضي
      if (category != null && category.isNotEmpty && category != 'all' && category != 'All') {
        query = query.eq('category', category.trim());
      }
      // لو category == 'all' أو null أو '' → مش بنضيف فلتر كاتيجوري → يجيب كل منتجات الفيندر

      // البحث
      if (search != null && search.isNotEmpty) {
        query = query.ilike('name', '%$search%');
      }

      query = query.order('created_at', ascending: false);
      query = query.range(offset, offset + limit - 1);

      final response = await query;

      if (response == null || response is! List) return [];

      return (response as List)
          .cast<Map<String, dynamic>>()
          .map((e) => ProductModel.fromMap(e))
          .toList();
    } catch (e) {
      print('Get products error: $e');
      return [];
    }
  }

  Future<List<String>> uploadUpdatedImages(List<String> images) async {

    List<String> urls = [];
    for (var img in images) {
      if (!img.startsWith('http')) {
        final file = File(img);
        var uuid = Uuid();
        final fileName = "${uuid.v4()}.jpg";
           await client.storage.from('products').upload(fileName, file);
        final url = client.storage.from('products').getPublicUrl(fileName);
        urls.add(url);
      } else {
        urls.add(img); // الصور اللي أصلًا URLs
      }
    }
    return urls;

  }

  /// رفع الصور على Supabase Storage وإرجاع الـ URLs
  Future<List<String>> uploadImages(List<File> files) async {
    final List<String> urls = [];

    for (var file in files) {
      try {
        final fileName = DateTime.now().millisecondsSinceEpoch.toString() + ".jpg";

        // رفع الصورة
        await client.storage.from('products').upload(fileName, file);

        // الحصول على الرابط العام مباشرة
        final url = client.storage.from('products').getPublicUrl(fileName);
        urls.add(url);
      } catch (e) {
        print('Upload image exception: $e');
      }
    }

    return urls;
  }

  /// إضافة منتج جديد
  Future<bool> addProduct(ProductModel product) async {
    try {
      final response = await client.from('products').insert([product.toMap()]);

      if (response != null) {
        print('Add product error: ${response!.message}');
        return false;
      }

      return true;
    } catch (e) {
      print('Add product exception: $e');
      return false;
    }
  }

  /// تعديل منتج


  Future<bool> updateProduct(ProductModel product) async {
    try {
      final response = await client
          .from('products')
          .update(product.toMap())
          .eq('id', product.id);

      if (response != null) {
        print('Update product error: ${response!.message}');
        return false;
      }

      return true;
    } catch (e) {
      print('Update product exception: $e');
      return false;
    }
  }

  /// حذف منتج
  Future<bool> deleteProduct(String id) async {
    try {
      final response = await client.from('products').delete().eq('id', id);

      if (response != null) {
        print('Delete product error: ${response!.message}');
        return false;
      }

      return true;
    } catch (e) {
      print('Delete product exception: $e');
      return false;
    }
  }
}
