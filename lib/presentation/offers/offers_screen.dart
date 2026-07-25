import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:merchant_app/core/SecureStorageService.dart';
import 'package:merchant_app/core/theme_controller.dart';
import 'package:merchant_app/presentation/offers/OffersController.dart';
import 'package:merchant_app/presentation/widgets/MyWidget.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../data/models/offer_model.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/offer_repository.dart';
import '../../data/repositories/product_repository.dart';
import '../../core/helpers.dart';
import 'package:uuid/uuid.dart';

class OffersScreen extends StatelessWidget {
  final OffersController controller = Get.put(OffersController());

  // ---------- Stitch "LUMIأˆRE" palette ----------
  Color _primary(bool d) => d ? Color(0xFF6FD7D6) : Color(0xFF006767);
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
  Color _onSurfaceVariant(bool d) =>
      d ? Color(0xFFC3C9C8) : Color(0xFF3D4949);
  Color _outline(bool d) => d ? Color(0xFF8A9494) : Color(0xFF6D7979);
  Color _outlineVariant(bool d) => d ? Color(0xFF414847) : Color(0xFFBCC9C8);
  Color _secondary(bool d) => d ? Color(0xFFC3C7C7) : Color(0xFF5D5F5B);
  Color _secondaryContainer(bool d) =>
      d ? Color(0xFF454744) : Color(0xFFE0E0DB);
  Color _onSecondaryContainer(bool d) =>
      d ? Color(0xFFC3C7C7) : Color(0xFF62635F);
  Color _error(bool d) => d ? Color(0xFFFFB4AB) : Color(0xFFBA1A1A);
  Color _onError(bool d) => d ? Color(0xFF690005) : Color(0xFFFFFFFF);
  Color _primaryFixedDim(bool d) => d ? Color(0xFF4A9C9B) : Color(0xFF6FD7D6);

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();
    return Obx(() {
      final isDark = themeController.isDark;
      final primary = _primary(isDark);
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
      final onSecondaryContainer = _onSecondaryContainer(isDark);
      final error = _error(isDark);
      final onError = _onError(isDark);
      final primaryFixedDim = _primaryFixedDim(isDark);

      return Scaffold(
        backgroundColor: background,
        body: Column(
          children: [
            // ===== Top App Bar =====
            Container(
              height: 64.h,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: surface,
                border: Border(
                  bottom: BorderSide(
                      color: outlineVariant.withOpacity(0.3), width: 1),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back,
                            color: onSurfaceVariant, size: 24.sp),
                        onPressed: () => Get.back(),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        "Add Offer",
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w600,
                          color: primary,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: Icon(Icons.shopping_bag_outlined,
                        color: onSurfaceVariant, size: 24.sp),
                    onPressed: () {},
                  ),
                ],
              ),
            ),

            // ===== Scrollable Content =====
            Expanded(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                padding: EdgeInsets.only(bottom: 24.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16.h),

                    // ===== Upload Section =====
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: GestureDetector(
                        onTap: controller.pickImage,
                        child: AspectRatio(
                          aspectRatio: 16 / 9,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.r),
                              color: surfaceContainerLow,
                            ),
                            foregroundDecoration: DashedBorder(
                              color: outlineVariant,
                              strokeWidth: 2,
                              radius: 12.r,
                            ),
                            child: controller.offerImage.value != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(12.r),
                                    child: Image.file(
                                      controller.offerImage.value!,
                                      fit: BoxFit.cover,
                                    ),
                                  )
                                : Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(16.w),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: primaryFixedDim,
                                        ),
                                        child: Icon(Icons.add_a_photo,
                                            color: primary, size: 32.sp),
                                      ),
                                      SizedBox(height: 12.h),
                                      Text(
                                        "Tap to upload promotional banner",
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                            color: onSurfaceVariant,
                                            fontSize: 14.sp),
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        "(Recommended ratio 16:9)",
                                        style: TextStyle(
                                            color: onSurfaceVariant,
                                            fontSize: 12.sp),
                                      ),
                                    ],
                                  ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 24.h),

                    // ===== Form Section =====
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 16.w),
                      padding: EdgeInsets.all(24.w),
                      decoration: BoxDecoration(
                        color: surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(12.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ===== Select Product =====
                          _fieldLabel("Select Product", onSurfaceVariant),
                          SizedBox(height: 8.h),
                          Obx(() => Container(
                                height: 48.h,
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color: outlineVariant, width: 1),
                                  borderRadius: BorderRadius.circular(12.r),
                                  color: surfaceContainerLow,
                                ),
                                child: DropdownButtonHideUnderline(
                                  child: DropdownButton<ProductModel>(
                                    hint: Text("Choose product",
                                        style: TextStyle(
                                            color: outline, fontSize: 14.sp)),
                                    value: controller
                                            .selectedProduct.value.id.isEmpty
                                        ? null
                                        : controller.selectedProduct.value,
                                    isExpanded: true,
                                    icon: Icon(Icons.expand_more,
                                        color: onSurfaceVariant, size: 24.sp),
                                    dropdownColor: surfaceContainerLowest,
                                    style: TextStyle(
                                        color: onSurface, fontSize: 14.sp),
                                    items: controller.products.map((p) {
                                      return DropdownMenuItem(
                                        value: p,
                                        child: Text(p.name,
                                            style: TextStyle(
                                                color: onSurface,
                                                fontSize: 14.sp)),
                                      );
                                    }).toList(),
                                    onChanged: (p) =>
                                        controller.selectedProduct.value = p!,
                                  ),
                                ),
                              )),
                          SizedBox(height: 20.h),

                          // ===== Offer Description =====
                          _fieldLabel("Offer Description", onSurfaceVariant),
                          SizedBox(height: 8.h),
                          Container(
                            height: 110.h,
                            padding: EdgeInsets.all(16.w),
                            decoration: BoxDecoration(
                              color: surfaceContainerLow,
                              border: Border.all(
                                  color: outlineVariant, width: 1),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: TextField(
                              controller: controller.descriptionController,
                              maxLines: null,
                              expands: true,
                              style: TextStyle(
                                  color: onSurface, fontSize: 14.sp),
                              decoration: InputDecoration(
                                hintText:
                                    "Write compelling offer details here...",
                                hintStyle: TextStyle(
                                    color: outline, fontSize: 14.sp),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),

                          // ===== Add Offer Button =====
                          SizedBox(
                            width: double.infinity,
                            height: 56.h,
                            child: ElevatedButton(
                              onPressed: controller.addOffer,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primary,
                                foregroundColor: onPrimary,
                                shape: StadiumBorder(),
                                elevation: 6,
                                shadowColor: primary.withOpacity(0.3),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Add Offer",
                                    style: TextStyle(
                                        fontSize: 20.sp,
                                        fontWeight: FontWeight.w600,
                                        color: onPrimary),
                                  ),
                                  SizedBox(width: 8.w),
                                  Icon(Icons.send,
                                      color: onPrimary, size: 20.sp),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 32.h),

                    // ===== Your Offers =====
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.local_offer,
                                  color: primary, size: 22.sp),
                              SizedBox(width: 8.w),
                              Text(
                                "Your Offers",
                                style: TextStyle(
                                    fontSize: 22.sp,
                                    fontWeight: FontWeight.bold,
                                    color: onSurface),
                              ),
                            ],
                          ),
                          Obx(() => Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12.w, vertical: 4.h),
                                decoration: BoxDecoration(
                                  color: secondaryContainer,
                                  borderRadius: BorderRadius.circular(9999),
                                ),
                                child: Text(
                                  "${controller.offers.length}",
                                  style: TextStyle(
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.bold,
                                      color: onSecondaryContainer),
                                ),
                              )),
                        ],
                      ),
                    ),
                    SizedBox(height: 16.h),

                    // ===== Horizontal Offer List =====
                    Obx(() {
                      if (controller.offers.isEmpty) {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: 16.w, vertical: 40.h),
                          child: Center(
                            child: Column(
                              children: [
                                Icon(Icons.local_offer_outlined,
                                    size: 56.sp, color: onSurfaceVariant),
                                SizedBox(height: 12.h),
                                Text("No offers yet",
                                    style: TextStyle(
                                        color: onSurfaceVariant,
                                        fontSize: 15.sp)),
                              ],
                            ),
                          ),
                        );
                      }
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          children: controller.offers.map((offer) {
                            return Container(
                              width: 280.w,
                              margin: EdgeInsets.only(right: 16.w),
                              child: _offerCard(offer, isDark, controller,
                                  primary, onSurface, onSurfaceVariant, error,
                                  onError, surface, surfaceContainer),
                            );
                          }).toList(),
                        ),
                      );
                    }),

                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _fieldLabel(String text, Color color) {
    return Text(text,
        style: TextStyle(
            fontWeight: FontWeight.w600, fontSize: 14.sp, color: color));
  }

  Widget _offerCard(
    OfferModel offer,
    bool isDark,
    OffersController controller,
    Color primary,
    Color onSurface,
    Color onSurfaceVariant,
    Color error,
    Color onError,
    Color surface,
    Color surfaceContainer,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            AspectRatio(
              aspectRatio: 16 / 9,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: offer.imageUrl.isNotEmpty
                    ? Image.network(
                        offer.imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: surfaceContainer,
                          child: Icon(Icons.image_not_supported,
                              color: onSurfaceVariant),
                        ),
                      )
                    : Container(
                        color: surfaceContainer,
                        child: Icon(Icons.image_not_supported,
                            color: onSurfaceVariant),
                      ),
              ),
            ),
            Positioned(
              top: 8.h,
              right: 8.w,
              child: GestureDetector(
                onTap: () => _confirmDelete(controller, offer),
                child: Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: surface.withOpacity(0.6),
                  ),
                  child: Icon(Icons.delete,
                      color: error, size: 20.sp),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        Text(
          offer.description,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: onSurface,
          ),
        ),
      ],
    );
  }

  void _confirmDelete(OffersController controller, OfferModel offer) {
    Get.dialog(
      Center(
        child: Container(
          width: 320.w,
          padding: EdgeInsets.all(20.w),
          decoration: BoxDecoration(
            color: _surface(true),
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.red.withOpacity(0.12),
                ),
                child: Icon(Icons.delete_outline,
                    color: Colors.redAccent, size: 44.sp),
              ),
              SizedBox(height: 16.h),
              Text("Delete Offer?",
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
              SizedBox(height: 8.h),
              Text("This action cannot be undone.",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14.sp, color: Colors.white70)),
              SizedBox(height: 22.h),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => Get.back(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white24,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      child:
                          Text("Cancel", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        controller.deleteOffer(offer);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                      ),
                      child:
                          Text("Delete", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: true,
    );
  }
}

// ---------- Dashed border for the upload zone ----------
class DashedBorder extends Decoration {
  final Color color;
  final double strokeWidth;
  final double radius;

  const DashedBorder({
    required this.color,
    this.strokeWidth = 2,
    this.radius = 12,
  });

  @override
  BoxPainter createBoxPainter([VoidCallback? onChanged]) =>
      _DashedBorderPainter(color, strokeWidth, radius);
}

class _DashedBorderPainter extends BoxPainter {
  final Color color;
  final double strokeWidth;
  final double radius;

  _DashedBorderPainter(this.color, this.strokeWidth, this.radius);

  @override
  void paint(Canvas canvas, Offset offset, ImageConfiguration configuration) {
    final size = configuration.size!;
    final rect = offset & size;
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final r = Radius.circular(radius);
    final path = Path()..addRRect(RRect.fromRectAndRadius(rect, r));

    final dashWidth = 6.0;
    final dashSpace = 4.0;
    final metric = path.computeMetrics().first;
    var distance = 0.0;
    final length = metric.length;
    while (distance < length) {
      final next = distance + dashWidth;
      final segment = metric.extractPath(distance, next.clamp(0, length));
      canvas.drawPath(segment, paint);
      distance += dashWidth + dashSpace;
    }
  }
}
