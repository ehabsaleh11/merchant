import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:merchant_app/core/app_colors.dart';
import 'package:merchant_app/presentation/edit_product/EditProductScreen.dart';
import 'package:merchant_app/presentation/product_details/ProductDetailsController.dart';
import 'package:merchant_app/presentation/widgets/CustomButton.dart';
import '../../../data/models/product_model.dart';

const _gradient = LinearGradient(
  colors: [Color(0xFF00bbff), Color(0xFF0078aa), Color(0xFF00334a)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

class ProductDetailsScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProductDetailsController());
    controller.setProduct(product);

    final size = MediaQuery.of(context).size;
    final isDark = controller.themeController.isDark;

    return Scaffold(
      backgroundColor: AppColors.background(isDark),
      body: Obx(() {
        final p = controller.product.value;
        final images = p.images.isNotEmpty ? p.images : [''];

        final carouselController = CarouselSliderController();

        return CustomScrollView(
          slivers: [
            // 🔹 Hero image (rounded) + back button + counter
            SliverToBoxAdapter(
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: CarouselSlider(
                        carouselController: carouselController,
                        items: images.map((imageUrl) {
                          return Image.network(
                            imageUrl,
                            fit: BoxFit.cover,
                            height: size.height * 0.40,
                            width: double.infinity,
                            errorBuilder: (_, __, ___) => Container(
                              height: size.height * 0.40,
                              color: Colors.grey[200],
                              child: const Icon(Icons.image_not_supported,
                                  size: 60, color: Colors.grey),
                            ),
                          );
                        }).toList(),
                        options: CarouselOptions(
                          height: size.height * 0.40,
                          viewportFraction: 1.0,
                          autoPlay: images.length > 1,
                          autoPlayInterval: const Duration(seconds: 4),
                          enlargeCenterPage: false,
                          onPageChanged: (index, _) =>
                              controller.currentImageIndex.value = index,
                        ),
                      ),
                    ),
                  ),
                  // back button
                  Positioned(
                    top: 24,
                    left: 16,
                    child: _circleButton(
                      context,
                      icon: Icons.arrow_back_ios_new_rounded,
                      onTap: () => Get.back(),
                    ),
                  ),
                  // photo counter
                  if (images.length > 1)
                    Positioned(
                      top: 28,
                      right: 28,
                      child: Obx(() => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${controller.currentImageIndex.value + 1}/${images.length}',
                              style: GoogleFonts.cairo(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )),
                    ),
                ],
              ),
            ),

            // 🔹 Thumbnail strip
            if (images.length > 1)
              SliverToBoxAdapter(
                child: Obx(() => SizedBox(
                      height: 72,
                      child: ListView.separated(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        scrollDirection: Axis.horizontal,
                        itemCount: images.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemBuilder: (_, i) {
                          final active =
                              controller.currentImageIndex.value == i;
                          return GestureDetector(
                            onTap: () {
                              controller.currentImageIndex.value = i;
                              carouselController.animateToPage(i);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: active
                                      ? const Color(0xFF0078aa)
                                      : Colors.transparent,
                                  width: 2.5,
                                ),
                                boxShadow: active
                                    ? [
                                        BoxShadow(
                                          color: const Color(0xFF0078aa)
                                              .withOpacity(0.3),
                                          blurRadius: 8,
                                        )
                                      ]
                                    : null,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network(
                                  images[i],
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    color: Colors.grey[200],
                                    child: const Icon(Icons.image_not_supported,
                                        size: 24, color: Colors.grey),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    )),
              ),

            // 🔹 Product Info
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                decoration: BoxDecoration(
                  color: AppColors.surface(isDark),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(isDark ? 0.25 : 0.06),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name + rating
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            p.name,
                            style: GoogleFonts.cairo(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.text(isDark),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        _ratingBadge(p.rating),
                      ],
                    ),
                    const SizedBox(height: 10),

                    // Category chip + store
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (p.category.isNotEmpty)
                          _chip(Icons.category_outlined, p.category, isDark),
                        if (p.store_name.isNotEmpty)
                          _chip(Icons.store_outlined, p.store_name, isDark),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Price
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${p.price.toStringAsFixed(2)}',
                          style: GoogleFonts.cairo(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF0078aa),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 5),
                          child: Text(
                            'EGP',
                            style: GoogleFonts.cairo(
                              fontSize: 16,
                              color: Colors.grey,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const Spacer(),
                        _stockBadge(p.quantity),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Description
                    Text(
                      'Description',
                      style: GoogleFonts.cairo(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.text(isDark),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      p.description.isNotEmpty
                          ? p.description
                          : 'No description available.',
                      style: GoogleFonts.cairo(
                        fontSize: 15,
                        height: 1.6,
                        color: AppColors.textSecondary(isDark),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Stats grid
                    Row(
                      children: [
                        Expanded(
                          child: _statTile(
                            Icons.inventory_2_outlined,
                            '${p.quantity}',
                            'In Stock',
                            const Color(0xFF0078aa),
                            isDark,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _statTile(
                            Icons.star_outline_rounded,
                            p.rating.toStringAsFixed(1),
                            'Rating',
                            const Color(0xFFF7C600),
                            isDark,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _statTile(
                            Icons.attach_money_rounded,
                            p.price.toStringAsFixed(0),
                            'Price',
                            Colors.green,
                            isDark,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
      // 🔹 Sticky action bar
      bottomNavigationBar: Obx(() {
        final p = controller.product.value;
        return SafeArea(
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: _gradient,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF0078aa).withOpacity(0.35),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: CustomButton(
                      text: "Edit Product",
                      color: Colors.transparent,
                      textColor: Colors.white,
                      onPressed: () {
                        Get.to(() => EditProductScreen(
                              product: p,
                              categories: controller.categories,
                            ));
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  height: 50,
                  width: 50,
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.delete_outline_rounded,
                        color: Colors.red),
                    onPressed: () async {
                      final confirm = await showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: Text("Delete Product",
                              style: GoogleFonts.cairo()),
                          content: Text(
                              "Are you sure you want to delete this product?",
                              style: GoogleFonts.cairo()),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: Text("Cancel", style: GoogleFonts.cairo()),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: Text("Delete",
                                  style: GoogleFonts.cairo(color: Colors.red)),
                            ),
                          ],
                        ),
                      );

                      if (confirm == true) {
                        final success = await controller.deleteProduct();
                        if (success) {
                          Get.back();
                          Get.snackbar(
                              "Deleted", "Product removed successfully");
                        } else {
                          Get.snackbar("Error", "Failed to delete product");
                        }
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  // 🔹 Circular icon button (back)
  Widget _circleButton(BuildContext context,
      {required IconData icon, required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Material(
        color: Colors.white.withOpacity(0.9),
        shape: const CircleBorder(),
        elevation: 2,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Icon(icon, color: const Color(0xFF1B263B), size: 20),
          ),
        ),
      ),
    );
  }

  // 🔹 Rating badge
  Widget _ratingBadge(double rating) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF7C600).withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star_rounded, color: Color(0xFFF7C600), size: 18),
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: GoogleFonts.cairo(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF1B263B),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Category / store chip
  Widget _chip(IconData icon, String label, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.chipFill(isDark),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: AppColors.brand),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.cairo(
              fontSize: 13,
              color: AppColors.brand,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Stock badge
  Widget _stockBadge(int quantity) {
    final inStock = quantity > 0;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: inStock
            ? Colors.green.withOpacity(0.12)
            : Colors.red.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        inStock ? '$quantity in stock' : 'Out of stock',
        style: GoogleFonts.cairo(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: inStock ? Colors.green : Colors.red,
        ),
      ),
    );
  }

  // 🔹 Stat tile
  Widget _statTile(
      IconData icon, String value, String label, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.statFill(isDark),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.statBorder(isDark)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.cairo(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.text(isDark),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.cairo(
                fontSize: 12, color: AppColors.textSecondary(isDark)),
          ),
        ],
      ),
    );
  }
}
