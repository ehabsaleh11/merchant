import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:merchant_app/core/SecureStorageService.dart';
import 'package:merchant_app/data/repositories/CategoryRepository.dart';
import 'package:merchant_app/presentation/widgets/MyWidget.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/product_repository.dart';
 import '../../core/helpers.dart';
import 'package:uuid/uuid.dart';

class AddProductController extends GetxController {
  final ProductRepository repository = ProductRepository();
  final CategoryRepository categoryRepository = CategoryRepository(); // جديد

  var nameController = TextEditingController();
  var descriptionController = TextEditingController();
  var priceController = TextEditingController();
  var quantityController = TextEditingController();
  var images = <XFile>[].obs; // استخدمنا XFile من image_picker
  var selectedCategory = ''.obs;
  var categories = <String>[].obs; // قائمة الاقسام من السوبابيز

  final ImagePicker picker = ImagePicker();

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  // جلب الاقسام من Supabase
  void fetchCategories() async {
    final data = await categoryRepository.getCategories(); // List<CategoryModel>
    categories.value = data.map((c) => c.category_name).toList(); // حولها لـ List<String>
    if (categories.isNotEmpty) selectedCategory.value = categories.first;
  }
  void showAddCategoryDialog() {
    final nameController = TextEditingController();
    final iconController = TextEditingController();

    Get.dialog(
      Dialog(
        backgroundColor: Color(0xFF0D1B2A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.r)),
        insetPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ===== Title =====
              Text(
                "Add New Category",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 20.h),

              // ===== Name Field =====
              TextField(
                controller: nameController,
                style: TextStyle(color: Colors.white, fontSize: 16.sp),
                decoration: InputDecoration(
                  labelText: "Category Name",
                  labelStyle: TextStyle(color: Colors.grey[400], fontSize: 14.sp),
                  filled: true,
                  fillColor: Color(0xFF1B263B),
                  contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16.r), borderSide: BorderSide.none),
                ),
              ),
              SizedBox(height: 16.h),

              // ===== Icon Field =====
              TextField(
                controller: iconController,
                style: TextStyle(color: Colors.white, fontSize: 16.sp),
                decoration: InputDecoration(
                  labelText: "Icon (emoji or URL)",
                  labelStyle: TextStyle(color: Colors.grey[400], fontSize: 14.sp),
                  filled: true,
                  fillColor: Color(0xFF1B263B),
                  contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16.r), borderSide: BorderSide.none),
                ),
              ),
              SizedBox(height: 28.h),

              // ===== Buttons =====
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        if (nameController.text.trim().isEmpty) {
                          Get.snackbar(
                            "Error",
                            "Category name is required",
                            colorText: Colors.white,
                            backgroundColor: Colors.red,
                          );
                          return;
                        }

                        await categoryRepository.addCategory(
                          nameController.text.trim(),
                          iconController.text.trim(),
                        );
                        Get.back(); // Close dialog
                        fetchCategories(); // Refresh list
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
                      ),
                      child: Text(
                        "Add",
                        style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: Colors.grey[400]!, width: 1.5),
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
                      ),
                      child: Text(
                        "Cancel",
                        style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.grey[300]),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }


   // اختيار صورة واحدة او مجموعة صور
  Future<void> pickImages() async {
    final pickedFiles = await picker.pickMultiImage(imageQuality: 80);
    if (pickedFiles != null) {
      images.addAll(pickedFiles);
    }
  }

  // حذف صورة من القائمة
  void removeImage(int index) {
    images.removeAt(index);
  }

  void addProduct() async {
    if (nameController.text.isEmpty ||
        priceController.text.isEmpty ||
        selectedCategory.value.isEmpty) {
      showSnack('Please fill required fields', isError: true);
      return;
    }

    try {
      showLoading(); // لو عندك طريقة لإظهار Progress

      // رفع الصور على Storage
      final files = images.map((xfile) => File(xfile.path)).toList();
      final imageUrls = await repository.uploadImages(files);

      var uuid = Uuid();
      final currentUser = await SecureStorageService.getUser();
       final product = ProductModel(
         store_name: currentUser?.storeName??"",
         vendor_id: currentUser!.id,
        id: uuid.v4(),
        name: nameController.text,
        description: descriptionController.text,
        price: double.tryParse(priceController.text) ?? 0.0,
        quantity: int.tryParse(quantityController.text) ?? 0,
        images: imageUrls, // روابط الصور بعد رفعها
        rating: 0.0,
        category: selectedCategory.value,
      );

      final success = await repository.addProduct(product);
      if (success) {
        showSnack('Product added successfully');
        Get.back();
      } else {
        showSnack('Failed to add product', isError: true);
      }
    } catch (e) {
      showSnack('Error: $e', isError: true);
    } finally {
      hideLoading(); // اخفاء الـ Progress
      resetApp();
    }
  }


}
