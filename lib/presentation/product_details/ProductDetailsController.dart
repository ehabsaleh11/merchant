import 'package:get/get.dart';
import 'package:merchant_app/core/theme_controller.dart';
import 'package:merchant_app/data/repositories/CategoryRepository.dart';
import '../../../data/models/product_model.dart';
import '../../../data/repositories/product_repository.dart';

class ProductDetailsController extends GetxController {
  final ProductRepository repository = ProductRepository();
  final ThemeController themeController = Get.find();

  Rx<ProductModel> product = ProductModel.empty().obs;
  RxBool loading = false.obs;
  RxInt currentImageIndex = 0.obs;
  var selectedCategory = ''.obs;
  var categories = <String>[].obs; // قائمة الاقسام من السوبابيز
  final CategoryRepository categoryRepository = CategoryRepository(); // جديد

  void setProduct(ProductModel model) {
    product.value = model;
  }

  @override
  void onInit() {
    fetchCategories();
    super.onInit();
  }

  // جلب الاقسام من Supabase
  void fetchCategories() async {
    final data =
        await categoryRepository.getCategories(); // List<CategoryModel>
    categories.value =
        data.map((c) => c.category_name).toList(); // حولها لـ List<String>
    if (categories.isNotEmpty) selectedCategory.value = categories.first;
  }

  Future<bool> deleteProduct() async {
    loading.value = true;
    final result = await repository.deleteProduct(product.value.id);
    loading.value = false;
    return result;
  }
}
