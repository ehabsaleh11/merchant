import 'package:get/get.dart';
import 'package:merchant_app/data/models/CategoryModel.dart';
import 'package:merchant_app/data/models/offer_model.dart';
import 'package:merchant_app/data/repositories/CategoryRepository.dart';
import 'package:merchant_app/data/repositories/offer_repository.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/product_repository.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class HomeController extends GetxController {
  final ProductRepository productRepo = ProductRepository();
  final CategoryRepository categoryRepo = CategoryRepository();
  final OfferRepository offerRepository = OfferRepository();

  // Data
  var offers = <OfferModel>[].obs;
  var currentOfferIndex = 0.obs;
  var products = <ProductModel>[].obs;
  var categories = <CategoryModel>[].obs;

  // Filters
  var selectedCategory = ''.obs;
  var searchText = ''.obs;

  // Pagination
  final int pageSize = 20;
  var isLoading = true.obs;
  var isLoadingMore = false.obs;
  var hasMore = true.obs;
  var currentOffset = 0;

  // Pull to refresh
  final refreshController = Get.put(RefreshController());

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    fetchOffers();
    fetchProducts(refresh: true);

    // لما تغير الكاتيجوري أو البحث → نبدأ من الأول
    ever(selectedCategory, (_) => fetchProducts(refresh: true));
    debounce(searchText, (_) => fetchProducts(refresh: true), time: Duration(milliseconds: 600));
  }

  void fetchOffers() async {
    offers.value = await offerRepository.getOffers();
  }

  void fetchCategories() async {
    final result = await categoryRepo.getCategories();
    categories.value = [
      CategoryModel(id: 'all', vendor_id: "123", category_name: 'All', icon: 'category'),
      ...result,
    ];
  }

  // ==== Pagination Core ====
  Future<void> fetchProducts({bool refresh = false}) async {
    if (refresh) {
      currentOffset = 0;
      products.clear();
      hasMore.value = true;
      isLoading.value = true;
    } else if (isLoadingMore.value || !hasMore.value) {
      return;
    } else {
      isLoadingMore.value = true;
    }

    try {
      final newProducts = await productRepo.getProducts(
        category: selectedCategory.value.isEmpty ? null : selectedCategory.value,
        search: searchText.value.isEmpty ? null : searchText.value,
        limit: pageSize,
        offset: currentOffset,
      );

      if (refresh) {
        products.assignAll(newProducts);
      } else {
        products.addAll(newProducts);
      }

      // لو جاب أقل من pageSize → خلّص
      if (newProducts.length < pageSize) {
        hasMore.value = false;
      } else {
        currentOffset += pageSize;
      }
    } catch (e) {
      Get.snackbar("خطأ", "فشل تحميل المنتجات");
    } finally {
      isLoading.value = false;
      isLoadingMore.value = false;
    }
  }

  // لما توصل للأسفل
  void loadMore() {
    if (hasMore.value && !isLoadingMore.value && !isLoading.value) {
      fetchProducts();
    }
  }

  // Select category
  void selectCategory(String categoryName) {
    selectedCategory.value = categoryName == 'All' ? '' : categoryName;
  }

  // Search
  void searchProducts(String text) {
    searchText.value = text.trim();
  }

  // Pull to refresh
  Future<void> onRefresh() async {
    await fetchProducts(refresh: true);
    refreshController.refreshCompleted();
  }
}
