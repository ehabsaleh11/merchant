import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:merchant_app/core/theme_controller.dart';
import 'package:merchant_app/presentation/home/widgets/product_item.dart';
import 'homeController.dart';

class HomeScreen extends StatelessWidget {
  final HomeController controller = Get.put(HomeController());

  HomeScreen({super.key});

  // ---------- Stitch "LUMIÈRE" palette ----------
  Color _primary(bool d) => d ? Color(0xFF6FD7D6) : Color(0xFF006767);
  Color _primaryContainer(bool d) => Color(0xFF008282);
  Color _onPrimary(bool d) => d ? Color(0xFF003737) : Color(0xFFFFFFFF);
  Color _background(bool d) => d ? Color(0xFF1C1B1B) : Color(0xFFFCF9F8);
  Color _surface(bool d) => d ? Color(0xFF1C1B1B) : Color(0xFFFCF9F8);
  Color _surfaceContainerLow(bool d) =>
      d ? Color(0xFF2A2828) : Color(0xFFF6F3F2);
  Color _surfaceContainer(bool d) => d ? Color(0xFF313030) : Color(0xFFF0EDED);
  Color _surfaceContainerHigh(bool d) =>
      d ? Color(0xFF3A3838) : Color(0xFFEAE7E7);
  Color _surfaceContainerLowest(bool d) =>
      d ? Color(0xFF121111) : Color(0xFFFFFFFF);
  Color _surfaceVariant(bool d) => d ? Color(0xFF3D4949) : Color(0xFFE5E2E1);
  Color _onSurface(bool d) => d ? Color(0xFFF3F0EF) : Color(0xFF1C1B1B);
  Color _onSurfaceVariant(bool d) => d ? Color(0xFFC3C9C8) : Color(0xFF3D4949);
  Color _outline(bool d) => d ? Color(0xFF8A9494) : Color(0xFF6D7979);
  Color _outlineVariant(bool d) => d ? Color(0xFF414847) : Color(0xFFBCC9C8);
  Color _secondary(bool d) => d ? Color(0xFFC3C7C7) : Color(0xFF5D5F5B);
  Color _secondaryContainer(bool d) =>
      d ? Color(0xFF454744) : Color(0xFFE0E0DB);
  Color _error(bool d) => d ? Color(0xFFFFB4AB) : Color(0xFFBA1A1A);

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();
    return Obx(() {
      final isDark = themeController.isDark;
      final primary = _primary(isDark);
      final primaryContainer = _primaryContainer(isDark);
      final onPrimary = _onPrimary(isDark);
      final background = _background(isDark);
      final surface = _surface(isDark);
      final surfaceContainerLow = _surfaceContainerLow(isDark);
      final surfaceContainer = _surfaceContainer(isDark);
      final surfaceContainerHigh = _surfaceContainerHigh(isDark);
      final surfaceContainerLowest = _surfaceContainerLowest(isDark);
      final surfaceVariant = _surfaceVariant(isDark);
      final onSurface = _onSurface(isDark);
      final onSurfaceVariant = _onSurfaceVariant(isDark);
      final outline = _outline(isDark);
      final outlineVariant = _outlineVariant(isDark);
      final secondary = _secondary(isDark);
      final secondaryContainer = _secondaryContainer(isDark);
      final error = _error(isDark);

      return Scaffold(
        backgroundColor: background,
        body: SafeArea(
          child: Column(
            children: [
              // ===== Top App Bar (glass) =====
              Container(
                height: 56.h,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                decoration: BoxDecoration(
                  color: surface.withOpacity(0.85),
                  border: Border(
                    bottom: BorderSide(
                        color: outlineVariant.withOpacity(0.3), width: 1),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "LUMIÈRE",
                      style: TextStyle(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                        color: primary,
                      ),
                    ),
                    Container(
                      width: 32.r,
                      height: 32.r,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: outlineVariant),
                        color: surfaceContainerHigh,
                      ),
                      child: Icon(Icons.person,
                          size: 18.sp, color: onSurfaceVariant),
                    ),
                  ],
                ),
              ),

              // ===== Scrollable Content =====
              Expanded(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      SizedBox(height: 16.h),

                      // ===== Search Bar =====
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Container(
                          height: 48.h,
                          decoration: BoxDecoration(
                            color: surfaceContainerLow,
                            borderRadius: BorderRadius.circular(24.r),
                          ),
                          child: TextField(
                            onChanged: controller.searchProducts,
                            style: TextStyle(color: onSurface, fontSize: 14.sp),
                            decoration: InputDecoration(
                              hintText:
                                  'Search across all product categories...',
                              hintStyle: TextStyle(
                                  color: onSurfaceVariant, fontSize: 14.sp),
                              border: InputBorder.none,
                              prefixIcon: Icon(Icons.search,
                                  color: onSurfaceVariant, size: 22.sp),
                              contentPadding:
                                  EdgeInsets.symmetric(vertical: 12.h),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 24.h),

                      // ===== Promotional Banner =====
                      _promoBanner(isDark, primary, onPrimary, surfaceContainer,
                          outlineVariant, onSurfaceVariant, controller),

                      SizedBox(height: 32.h),

                      // ===== Categories =====
                      _categories(isDark, primary, onPrimary, onSurface,
                          onSurfaceVariant, surfaceContainer, controller),

                      SizedBox(height: 32.h),

                      // ===== Product Grid =====
                      _productGrid(isDark, onSurface, onSurfaceVariant, primary,
                          context, controller),

                      SizedBox(height: 24.h),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  // ---------- Promotional Banner ----------
  Widget _promoBanner(
      bool isDark,
      Color primary,
      Color onPrimary,
      Color surfaceContainer,
      Color outlineVariant,
      Color onSurfaceVariant,
      HomeController controller) {
    return Obx(() {
      if (controller.offers.isEmpty) {
        return SizedBox(
          height: 200.h,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.local_offer_outlined,
                    size: 48.sp, color: onSurfaceVariant),
                SizedBox(height: 8.h),
                Text("No offers available",
                    style: TextStyle(fontSize: 14.sp, color: onSurfaceVariant)),
              ],
            ),
          ),
        );
      }

      return Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: CarouselSlider(
              options: CarouselOptions(
                aspectRatio: 16 / 9,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 1.0,
                onPageChanged: (index, reason) {
                  controller.currentOfferIndex.value = index;
                },
              ),
              items: controller.offers.map((offer) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      image: DecorationImage(
                        image: NetworkImage(offer.imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.65),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 24.w,
                          right: 24.w,
                          bottom: 24.h,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                offer.description.isNotEmpty
                                    ? offer.description
                                    : "Curated Collections for You",
                                style: TextStyle(
                                  fontSize: 22.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 12.h),
                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primary,
                                  foregroundColor: onPrimary,
                                  shape: StadiumBorder(),
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 24.w, vertical: 10.h),
                                  elevation: 4,
                                ),
                                child: Text("Shop Now",
                                    style: TextStyle(
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(controller.offers.length, (index) {
              final active = controller.currentOfferIndex.value == index;
              return AnimatedContainer(
                duration: Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                width: active ? 24.w : 6.w,
                height: 6.h,
                decoration: BoxDecoration(
                  color: active ? primary : outlineVariant,
                  borderRadius: BorderRadius.circular(6.r),
                ),
              );
            }),
          ),
        ],
      );
    });
  }

  // ---------- Categories ----------
  Widget _categories(
      bool isDark,
      Color primary,
      Color onPrimary,
      Color onSurface,
      Color onSurfaceVariant,
      Color surfaceContainer,
      HomeController controller) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Categories",
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: onSurface)),
              TextButton(
                onPressed: () => Get.toNamed('/offers'),
                child: Text("View All",
                    style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: primary)),
              ),
            ],
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 44.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: controller.categories.length,
            itemBuilder: (context, index) {
              final category = controller.categories[index];
              final isAll = category.category_name == 'All';
              return Obx(() {
                final isSelected = controller.selectedCategory.value ==
                    (isAll ? '' : category.category_name);
                return GestureDetector(
                  onTap: () =>
                      controller.selectCategory(category.category_name),
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 300),
                    margin: EdgeInsets.only(right: 12.w),
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                    decoration: BoxDecoration(
                      color: isSelected ? primary : surfaceContainer,
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          isAll ? Icons.grid_view : Icons.category,
                          color: isSelected ? onPrimary : onSurfaceVariant,
                          size: 20.sp,
                        ),
                        SizedBox(width: 8.w),
                        Text(
                          category.category_name,
                          style: TextStyle(
                            color: isSelected ? onPrimary : onSurfaceVariant,
                            fontWeight:
                                isSelected ? FontWeight.w600 : FontWeight.w500,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              });
            },
          ),
        ),
      ],
    );
  }

  // ---------- Product Grid ----------
  Widget _productGrid(bool isDark, Color onSurface, Color onSurfaceVariant,
      Color primary, BuildContext context, HomeController controller) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Obx(() {
        if (controller.isLoading.value && controller.products.isEmpty) {
          return Center(child: CircularProgressIndicator(color: primary));
        }
        if (controller.products.isEmpty) {
          return Center(
            child: Text("لا توجد منتجات",
                style: TextStyle(color: onSurfaceVariant, fontSize: 18.sp)),
          );
        }
        final cardWidth = (MediaQuery.of(context).size.width - 32.w - 16.w) / 2;
        return Wrap(
          spacing: 16.w,
          runSpacing: 16.h,
          children: [
            ...controller.products.map((product) {
              return SizedBox(
                width: cardWidth,
                child: ProductItem(product: product),
              );
            }).toList(),
            if (controller.hasMore.value)
              SizedBox(
                width: double.infinity,
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(16.h),
                    child: CircularProgressIndicator(color: onSurfaceVariant),
                  ),
                ),
              ),
          ],
        );
      }),
    );
  }
}
