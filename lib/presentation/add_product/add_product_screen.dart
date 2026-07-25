import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:merchant_app/core/theme_controller.dart';
import 'package:merchant_app/presentation/add_product/AddProductController.dart';

class AddProductScreen extends StatelessWidget {
  final AddProductController controller = Get.put(AddProductController());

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
  Color _error(bool d) => d ? Color(0xFFFFB4AB) : Color(0xFFBA1A1A);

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
      final error = _error(isDark);

      return Scaffold(
        backgroundColor: background,
        body: SingleChildScrollView(
          child: Column(
            children: [
              // ===== Gradient Header =====
              Container(
                width: double.infinity,
                padding: EdgeInsets.only(
                    top: MediaQuery.of(context).padding.top + 16.h,
                    bottom: 48.h,
                    left: 16.w,
                    right: 16.w),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isDark
                        ? [Color(0xFF001F3F), Color(0xFF2D4263), surfaceVariant]
                        : [
                            Color(0xFF001F3F),
                            Color(0xFF2D4263),
                            Color(0xFFE5E7EB)
                          ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => Get.back(),
                          child: Container(
                            width: 40.r,
                            height: 40.r,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.1),
                            ),
                            child: Icon(Icons.arrow_back,
                                color: Colors.white, size: 22.sp),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Text(
                            "Create a New Product",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      "Fill the details below to add it to your store.",
                      style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 14.sp),
                    ),
                  ],
                ),
              ),

              // ===== Form Card =====
              Transform.translate(
                offset: Offset(0, -24.h),
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 16.w),
                  padding: EdgeInsets.all(24.w),
                  decoration: BoxDecoration(
                    color: surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(16.r),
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
                      // ===== Upload Section =====
                      Text(
                        "Product Images",
                        style: TextStyle(
                            color: onSurfaceVariant,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500),
                      ),
                      SizedBox(height: 8.h),
                      GestureDetector(
                        onTap: controller.pickImages,
                        child: Container(
                          width: double.infinity,
                          height: 160.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.r),
                            color: surfaceContainerLow,
                          ),
                          foregroundDecoration: DashedBorder(
                            color: outlineVariant,
                            strokeWidth: 2,
                            radius: 12.r,
                          ),
                          child: Obx(() => controller.images.isEmpty
                              ? Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Container(
                                      width: 48.r,
                                      height: 48.r,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: primary.withOpacity(0.1),
                                      ),
                                      child: Icon(Icons.photo_camera,
                                          color: primary, size: 24.sp),
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      "Tap to upload images",
                                      style: TextStyle(
                                          color: onSurfaceVariant,
                                          fontSize: 12.sp),
                                    ),
                                  ],
                                )
                              : Padding(
                                  padding: EdgeInsets.all(12.w),
                                  child: Wrap(
                                    spacing: 10.w,
                                    runSpacing: 10.h,
                                    children: List.generate(
                                      controller.images.length,
                                      (index) {
                                        final img = controller.images[index];
                                        return Stack(
                                          children: [
                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                              child: Image.file(
                                                File(img.path),
                                                width: 80.w,
                                                height: 80.w,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            Positioned(
                                              top: -6,
                                              right: -6,
                                              child: GestureDetector(
                                                onTap: () => controller
                                                    .removeImage(index),
                                                child: CircleAvatar(
                                                  radius: 12.r,
                                                  backgroundColor: error,
                                                  child: Icon(Icons.close,
                                                      size: 14.sp,
                                                      color: Colors.white),
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                )),
                        ),
                      ),

                      SizedBox(height: 20.h),

                      // ===== Product Name =====
                      _buildLabel("Product Name", onSurfaceVariant),
                      buildInputField(
                          controller.nameController, "Enter product name",
                          dark: isDark,
                          primary: primary,
                          outlineVariant: outlineVariant,
                          surfaceContainerLow: surfaceContainerLow,
                          onSurface: onSurface,
                          outline: outline),

                      // ===== Description =====
                      _buildLabel("Description", onSurfaceVariant),
                      buildInputField(controller.descriptionController,
                          "Describe your product features...",
                          maxLines: 3,
                          dark: isDark,
                          primary: primary,
                          outlineVariant: outlineVariant,
                          surfaceContainerLow: surfaceContainerLow,
                          onSurface: onSurface,
                          outline: outline),

                      // ===== Price & Quantity =====
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel("Price", onSurfaceVariant),
                                buildInputField(
                                    controller.priceController, "0.00",
                                    keyboardType: TextInputType.number,
                                    prefix: "\$",
                                    dark: isDark,
                                    primary: primary,
                                    outlineVariant: outlineVariant,
                                    surfaceContainerLow: surfaceContainerLow,
                                    onSurface: onSurface,
                                    outline: outline),
                              ],
                            ),
                          ),
                          SizedBox(width: 16.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildLabel("Quantity", onSurfaceVariant),
                                buildInputField(
                                    controller.quantityController, "Qty",
                                    keyboardType: TextInputType.number,
                                    dark: isDark,
                                    primary: primary,
                                    outlineVariant: outlineVariant,
                                    surfaceContainerLow: surfaceContainerLow,
                                    onSurface: onSurface,
                                    outline: outline),
                              ],
                            ),
                          ),
                        ],
                      ),

                      // ===== Category =====
                      _buildLabel("Category", onSurfaceVariant),
                      Row(
                        children: [
                          Expanded(
                            child: Obx(() => Container(
                                  height: 48.h,
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 16.w),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: outlineVariant, width: 1),
                                    borderRadius: BorderRadius.circular(12.r),
                                    color: surfaceContainerLow,
                                  ),
                                  child: DropdownButtonHideUnderline(
                                    child: DropdownButton<String>(
                                      value: controller
                                              .selectedCategory.value.isEmpty
                                          ? null
                                          : controller.selectedCategory.value,
                                      isExpanded: true,
                                      hint: Text("Select category",
                                          style: TextStyle(
                                              color: outline, fontSize: 14.sp)),
                                      icon: Icon(Icons.expand_more,
                                          color: outline, size: 24.sp),
                                      dropdownColor: surfaceContainerLowest,
                                      style: TextStyle(
                                          color: onSurface, fontSize: 14.sp),
                                      items: controller.categories
                                          .map((e) => DropdownMenuItem(
                                                value: e,
                                                child: Text(e,
                                                    style: TextStyle(
                                                        fontSize: 14.sp,
                                                        color: onSurface)),
                                              ))
                                          .toList(),
                                      onChanged: (value) => controller
                                          .selectedCategory.value = value ?? '',
                                    ),
                                  ),
                                )),
                          ),
                          SizedBox(width: 12.w),
                          Container(
                            width: 48.r,
                            height: 48.r,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: primary,
                              boxShadow: [
                                BoxShadow(
                                  color: primary.withOpacity(0.39),
                                  blurRadius: 14,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            child: IconButton(
                              onPressed: controller.showAddCategoryDialog,
                              icon: Icon(Icons.add,
                                  color: onPrimary, size: 24.sp),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 24.h),

                      // ===== Add Product Button =====
                      SizedBox(
                        width: double.infinity,
                        height: 56.h,
                        child: ElevatedButton(
                          onPressed: controller.addProduct,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primary,
                            foregroundColor: onPrimary,
                            shape: StadiumBorder(),
                            elevation: 6,
                            shadowColor: primary.withOpacity(0.39),
                          ),
                          child: Text(
                            "Add Product",
                            style: TextStyle(
                                fontSize: 20.sp,
                                fontWeight: FontWeight.w600,
                                color: onPrimary),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 24.h),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildLabel(String text, Color color) => Padding(
        padding: EdgeInsets.only(bottom: 8.h),
        child: Text(
          text,
          style: TextStyle(
              fontWeight: FontWeight.w500, fontSize: 16.sp, color: color),
        ),
      );

  Widget buildInputField(
    TextEditingController controller,
    String hint, {
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    bool dark = false,
    IconData? icon,
    String? prefix,
    required Color primary,
    required Color outlineVariant,
    required Color surfaceContainerLow,
    required Color onSurface,
    required Color outline,
  }) {
    final isDark = Get.find<ThemeController>().isDark;
    return Container(
      margin: EdgeInsets.only(bottom: 20.h),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          color: onSurface,
        ),
        decoration: InputDecoration(
          prefixIcon: prefix != null
              ? Padding(
                  padding: EdgeInsets.only(left: 16.w, right: 4.w),
                  child: Text(prefix,
                      style: TextStyle(color: onSurface, fontSize: 14.sp)),
                )
              : (icon != null ? Icon(icon, size: 20, color: outline) : null),
          prefixIconConstraints:
              prefix != null ? BoxConstraints(minWidth: 0, minHeight: 0) : null,
          hintText: hint,
          hintStyle: TextStyle(color: outline, fontSize: 14.sp),
          filled: true,
          fillColor: surfaceContainerLow,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: outlineVariant, width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.r),
            borderSide: BorderSide(color: primary, width: 1.4),
          ),
          contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w, vertical: maxLines > 1 ? 12.h : 0),
        ),
      ),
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
