import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:merchant_app/core/theme_controller.dart';
import 'package:merchant_app/presentation/edit_product/EditProductController.dart';
import '../../../data/models/product_model.dart';

class EditProductScreen extends StatelessWidget {
  final ProductModel product;
  final List<String> categories;
  final EditProductController controller = Get.put(EditProductController());

  // ---------- Stitch "LUMIÈRE" palette ----------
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
  Color _onSurfaceVariant(bool d) => d ? Color(0xFFC3C9C8) : Color(0xFF3D4949);
  Color _outline(bool d) => d ? Color(0xFF8A9494) : Color(0xFF6D7979);
  Color _outlineVariant(bool d) => d ? Color(0xFF414847) : Color(0xFFBCC9C8);
  Color _secondary(bool d) => d ? Color(0xFFC3C7C7) : Color(0xFF5D5F5B);
  Color _secondaryContainer(bool d) =>
      d ? Color(0xFF454744) : Color(0xFFE0E0DB);
  Color _onSecondaryContainer(bool d) =>
      d ? Color(0xFFC3C7C7) : Color(0xFF62635F);
  Color _error(bool d) => d ? Color(0xFFFFB4AB) : Color(0xFFBA1A1A);
  Color _onError(bool d) => d ? Color(0xFF690005) : Color(0xFFFFFFFF);

  EditProductScreen(
      {super.key, required this.product, required this.categories}) {
    controller.init(product, categories);
  }

  Widget _fieldLabel(String text, Color color) => Padding(
        padding: EdgeInsets.only(left: 4.w, bottom: 4.h),
        child: Text(
          text,
          style: TextStyle(
              fontSize: 12.sp, color: color, fontWeight: FontWeight.w300),
        ),
      );

  Widget _textField(
    TextEditingController ctrl,
    String label,
    Color surfaceContainerLow,
    Color outlineVariant,
    Color onSurface,
    Color onSurfaceVariant,
    Color primary, {
    TextInputType? keyboardType,
    int maxLines = 1,
    double height = 48,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel(label, onSurfaceVariant),
        Container(
          height: maxLines > 1 ? null : height.h,
          decoration: BoxDecoration(
            color: surfaceContainerLow,
            border: Border.all(color: outlineVariant, width: 1),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: TextField(
            controller: ctrl,
            keyboardType: keyboardType,
            maxLines: maxLines,
            style: TextStyle(color: onSurface, fontSize: 14.sp),
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w, vertical: maxLines > 1 ? 16.h : 0),
              border: InputBorder.none,
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
                borderSide: BorderSide(color: primary, width: 1.4),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _imageCarousel(
      Color surfaceContainer,
      Color outlineVariant,
      Color surfaceContainerLow,
      Color primary,
      Color onSurfaceVariant,
      Color error) {
    return Obx(() => SizedBox(
          height: 128.w,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            itemCount: controller.images.length + 1,
            itemBuilder: (context, index) {
              if (index == controller.images.length) {
                return GestureDetector(
                  onTap: controller.pickImage,
                  child: Container(
                    width: 128.w,
                    margin: EdgeInsets.only(right: 12.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                          color: outlineVariant,
                          width: 2,
                          style: BorderStyle.none),
                      color: surfaceContainerLow,
                    ),
                    foregroundDecoration: DashedBorder(
                      color: outlineVariant,
                      strokeWidth: 2,
                      radius: 12.r,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_a_photo, color: primary, size: 28.sp),
                        SizedBox(height: 4.h),
                        Text("Add more",
                            style: TextStyle(
                                color: onSurfaceVariant, fontSize: 12.sp)),
                      ],
                    ),
                  ),
                );
              }
              final img = controller.images[index];
              return Stack(
                children: [
                  Container(
                    width: 128.w,
                    margin: EdgeInsets.only(right: 12.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 8,
                            offset: Offset(0, 2))
                      ],
                      image: DecorationImage(
                        image: img.startsWith('http')
                            ? NetworkImage(img) as ImageProvider
                            : FileImage(File(img)),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 6.h,
                    right: 18.w,
                    child: GestureDetector(
                      onTap: () => controller.removeImage(index),
                      child: Container(
                        width: 28.r,
                        height: 28.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: error.withOpacity(0.7),
                        ),
                        child:
                            Icon(Icons.close, color: Colors.white, size: 18.sp),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ));
  }

  Widget _categoryDropdown(Color surfaceContainerLow, Color outlineVariant,
      Color onSurface, Color onSurfaceVariant, Color surfaceContainerLowest) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel("Category", onSurfaceVariant),
        Obx(() => Container(
              height: 48.h,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                border: Border.all(color: outlineVariant, width: 1),
                borderRadius: BorderRadius.circular(12.r),
                color: surfaceContainerLow,
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: controller.selectedCategory.value.isEmpty
                      ? null
                      : controller.selectedCategory.value,
                  isExpanded: true,
                  icon: Icon(Icons.keyboard_arrow_down,
                      color: onSurfaceVariant, size: 24.sp),
                  dropdownColor: surfaceContainerLowest,
                  style: TextStyle(color: onSurface, fontSize: 14.sp),
                  items: controller.categories
                      .map((c) => DropdownMenuItem(
                            value: c,
                            child: Text(c, style: TextStyle(color: onSurface)),
                          ))
                      .toList(),
                  onChanged: (val) =>
                      controller.selectedCategory.value = val ?? '',
                ),
              ),
            )),
      ],
    );
  }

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

      return Scaffold(
        backgroundColor: background,
        body: Column(
          children: [
            // ===== Top App Bar (midnight blue gradient) =====
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 16.h,
                  bottom: 16.h,
                  left: 16.w,
                  right: 16.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF001A33), Color(0xFF003366)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back,
                            color: Colors.white, size: 24.sp),
                        onPressed: () => Get.back(),
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        "Edit Product",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Padding(
                    padding: EdgeInsets.only(left: 40.w),
                    child: Text(
                      "Edit the details below to update it to your store.",
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 12.sp),
                    ),
                  ),
                ],
              ),
            ),

            // ===== Scrollable Content =====
            Expanded(
              child: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 24.h),

                    // ===== Product Images =====
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Text(
                        "Product Images",
                        style: TextStyle(
                            color: onSurface,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    _imageCarousel(surfaceContainer, outlineVariant,
                        surfaceContainerLow, primary, onSurfaceVariant, error),
                    SizedBox(height: 32.h),

                    // ===== Product Details =====
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Text(
                        "Product Details",
                        style: TextStyle(
                            color: onSurface,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 16.w),
                      padding: EdgeInsets.all(24.w),
                      decoration: BoxDecoration(
                        color: surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(20.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.06),
                            blurRadius: 20,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _textField(
                              controller.name,
                              "Product Name",
                              surfaceContainerLow,
                              outlineVariant,
                              onSurface,
                              onSurfaceVariant,
                              primary),
                          SizedBox(height: 20.h),
                          _textField(
                              controller.description,
                              "Description",
                              surfaceContainerLow,
                              outlineVariant,
                              onSurface,
                              onSurfaceVariant,
                              primary,
                              maxLines: 4,
                              height: 128),
                          SizedBox(height: 20.h),
                          Row(
                            children: [
                              Expanded(
                                child: _textField(
                                    controller.price,
                                    "Price",
                                    surfaceContainerLow,
                                    outlineVariant,
                                    onSurface,
                                    onSurfaceVariant,
                                    primary,
                                    keyboardType: TextInputType.number),
                              ),
                              SizedBox(width: 16.w),
                              Expanded(
                                child: _textField(
                                    controller.quantity,
                                    "Quantity",
                                    surfaceContainerLow,
                                    outlineVariant,
                                    onSurface,
                                    onSurfaceVariant,
                                    primary,
                                    keyboardType: TextInputType.number),
                              ),
                            ],
                          ),
                          SizedBox(height: 20.h),
                          _categoryDropdown(
                              surfaceContainerLow,
                              outlineVariant,
                              onSurface,
                              onSurfaceVariant,
                              surfaceContainerLowest),
                        ],
                      ),
                    ),
                    SizedBox(height: 32.h),
                  ],
                ),
              ),
            ),

            // ===== Bottom Action =====
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
              decoration: BoxDecoration(
                color: surface.withOpacity(0.8),
                border: Border(
                  top: BorderSide(
                      color: outlineVariant.withOpacity(0.3), width: 1),
                ),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: controller.updateProduct,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    foregroundColor: onPrimary,
                    shape: StadiumBorder(),
                    elevation: 4,
                    shadowColor: primary.withOpacity(0.3),
                  ),
                  child: Text(
                    "Update Product",
                    style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                        color: onPrimary),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

// ---------- Dashed border for the "Add more" tile ----------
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
