import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:merchant_app/core/helpers.dart';
import 'package:merchant_app/presentation/MainScreen/MainScreen.dart';
import 'package:merchant_app/presentation/home/homeController.dart';
import 'package:merchant_app/presentation/home/home_screen.dart';
import 'package:merchant_app/presentation/widgets/MyWidget.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/product_repository.dart';
import 'package:image_picker/image_picker.dart';

class EditProductController extends GetxController {
  final ProductRepository repository = ProductRepository();
  final ImagePicker picker = ImagePicker();

  late TextEditingController name;
  late TextEditingController description;
  late TextEditingController price;
  late TextEditingController quantity;
  late TextEditingController rating;

  RxString selectedCategory = ''.obs;
  RxList<String> images = <String>[].obs;

  late ProductModel product;
  late List<String> categories;

  void init(ProductModel p, List<String> cats) {
    product = p;
    categories = cats;

    name = TextEditingController(text: product.name);
    description = TextEditingController(text: product.description);
    price = TextEditingController(text: product.price.toString());
    quantity = TextEditingController(text: product.quantity.toString());
    rating = TextEditingController(text: product.rating.toString());
    selectedCategory.value = product.category;
    images.value = List.from(product.images);
  }

  Future<void> pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      images.add(picked.path); // للرفع الحقيقي تحتاج رفع السيرفر
    }
  }

  Future<void> updateProduct() async {
    showLoading();
    final updatedImages = await repository.uploadUpdatedImages(images);
    final updated = product.copyWith(
      name: name.text,
      description: description.text,
      price: double.tryParse(price.text) ?? product.price,
      quantity: int.tryParse(quantity.text) ?? product.quantity,
      rating: double.tryParse(rating.text) ?? product.rating,
      category: selectedCategory.value,
      images: updatedImages,
    );

    final result = await repository.updateProduct(updated);

    hideLoading();

    if (result) {
      Get.snackbar(
        "Updated",
        "Product updated successfully",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green[300],
        colorText: Colors.white,
      );

      resetApp();
    } else {
      Get.snackbar(
        "Error",
        "Failed to update",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red[300],
        colorText: Colors.white,
      );
    }
  }

  void removeImage(int index) {
    images.removeAt(index);
  }
}
