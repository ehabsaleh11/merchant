import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:merchant_app/core/SecureStorageService.dart';
import 'package:merchant_app/presentation/widgets/MyWidget.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/models/offer_model.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/offer_repository.dart';
import '../../data/repositories/product_repository.dart';
import '../../core/helpers.dart';
import 'package:uuid/uuid.dart';

class OffersController extends GetxController {
  final OfferRepository repository = OfferRepository();
  final ProductRepository productRepository = ProductRepository();
  var offerImage = Rx<File?>(null);

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      offerImage.value = File(picked.path);
    }
  }

  var offers = <OfferModel>[].obs;
  var products = <ProductModel>[].obs;
  var selectedProduct = ProductModel(
          vendor_id: '',
          store_name: '',
          id: '',
          name: '',
          description: '',
          price: 0,
          quantity: 0,
          images: [],
          rating: 0,
          category: '')
      .obs;
  var descriptionController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    fetchOffers();
    fetchProducts();
  }

  void fetchOffers() async {
    final result = await repository.getOffers();
    offers.value = result;
  }

  void fetchProducts() async {
    final result = await productRepository.getProducts();
    products.value = result;
  }

  void addOffer() async {
    if (selectedProduct.value.id.isEmpty ||
        descriptionController.text.isEmpty ||
        offerImage.value == null) {
      showSnack('Select image, product and enter description', isError: true);
      return;
    }
    showLoading();
    final currentUser = await SecureStorageService.getUser();
    var uuid = Uuid();

    // Upload Image
    final imagePath = 'offers/${uuid.v4()}.jpg';
    await Supabase.instance.client.storage
        .from('offers')
        .upload(imagePath, offerImage.value!);

    final imageUrl =
        Supabase.instance.client.storage.from('offers').getPublicUrl(imagePath);

    final offer = OfferModel(
      id: uuid.v4(),
      vendor_id: currentUser!.id,
      productId: selectedProduct.value.id,
      imageUrl: imageUrl,
      description: descriptionController.text,
    );

    final success = await repository.addOffer(offer);

    if (success) {
      hideLoading();
      showSnack("Offer added successfully");
      selectedProduct.value = ProductModel(
          vendor_id: '',
          store_name: '',
          id: '',
          name: '',
          description: '',
          price: 0,
          quantity: 0,
          images: [],
          rating: 0,
          category: '');
      descriptionController.text = "";
      offerImage.value = null;

      fetchOffers();
    } else {
      showSnack("Failed to add offer", isError: true);
    }
  }

  void deleteOffer(OfferModel offer) async {
    showLoading();
    final success = await repository.deleteOffer(offer.id);
    hideLoading();
    if (success) {
      showSnack("Offer deleted");
      fetchOffers();
    } else {
      showSnack("Failed to delete offer", isError: true);
    }
  }
}
