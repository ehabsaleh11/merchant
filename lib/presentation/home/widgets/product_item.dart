import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:merchant_app/core/theme_controller.dart';
import 'package:merchant_app/data/models/product_model.dart';
import 'package:merchant_app/presentation/product_details/ProductDetailsScreen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductItem extends StatelessWidget {
  final ProductModel product;
  const ProductItem({required this.product});

  @override
  Widget build(BuildContext context) {
    final isDark = Get.find<ThemeController>().isDark;
    final primary = isDark ? Color(0xFF6FD7D6) : Color(0xFF006767);
    final onPrimary = isDark ? Color(0xFF003737) : Color(0xFFFFFFFF);
    final onSurface = isDark ? Color(0xFFF3F0EF) : Color(0xFF1C1B1B);
    final onSurfaceVariant = isDark ? Color(0xFFC3C9C8) : Color(0xFF3D4949);
    final surfaceContainer = isDark ? Color(0xFF313030) : Color(0xFFF0EDED);
    final surfaceContainerLow = isDark ? Color(0xFF2A2828) : Color(0xFFF6F3F2);
    final outlineVariant = isDark ? Color(0xFF414847) : Color(0xFFBCC9C8);

    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailsScreen(product: product)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== Image =====
          AspectRatio(
            aspectRatio: 1,
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.r),
                  child: Container(
                    width: double.infinity,
                    height: double.infinity,
                    color: surfaceContainerLow,
                    child: product.images.isNotEmpty
                        ? Image.network(
                            product.images.first,
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                              color: surfaceContainerLow,
                              child: Icon(Icons.image_not_supported,
                                  size: 50, color: onSurfaceVariant),
                            ),
                          )
                        : Icon(Icons.image, size: 50, color: onSurfaceVariant),
                  ),
                ),
                Positioned(
                  top: 8.h,
                  right: 8.w,
                  child: Container(
                    width: 32.r,
                    height: 32.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.8),
                    ),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: Icon(Icons.favorite_border,
                          size: 18.sp, color: primary),
                      onPressed: () {},
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 12.h),

          // ===== Name & Subtitle =====
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      color: onSurface,
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp),
                ),
                SizedBox(height: 2.h),
                Text(
                  product.store_name.isNotEmpty
                      ? product.store_name
                      : product.category,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: onSurfaceVariant, fontSize: 12.sp),
                ),
                SizedBox(height: 8.h),

                // ===== Price & Rating =====
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${product.price.toStringAsFixed(2)}',
                      style: TextStyle(
                          color: primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp),
                    ),
                    Row(
                      children: [
                        Icon(Icons.star, size: 14.sp, color: Colors.amber),
                        SizedBox(width: 2.w),
                        Text(
                          product.rating.toStringAsFixed(1),
                          style: TextStyle(
                              color: onSurfaceVariant, fontSize: 12.sp),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 12.h),

                // ===== Quantity Stepper =====
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: surfaceContainer,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _stepBtn(
                          Icons.remove, primary, onPrimary, outlineVariant),
                      Text(
                        '${product.quantity}',
                        style: TextStyle(
                            color: onSurface,
                            fontWeight: FontWeight.bold,
                            fontSize: 12.sp),
                      ),
                      _stepBtn(Icons.add, primary, onPrimary, outlineVariant),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepBtn(
      IconData icon, Color primary, Color onPrimary, Color outlineVariant) {
    return Container(
      width: 24.r,
      height: 24.r,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: Icon(icon, size: 16.sp, color: primary),
        onPressed: () {},
      ),
    );
  }
}
