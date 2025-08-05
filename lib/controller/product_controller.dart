import 'package:get/get.dart';
import 'package:untitled1/model/product_model.dart';
import 'package:untitled1/repository/api_services.dart';

class ProductController extends GetxController {
  final ProductRepository productRepository = ProductRepository();

  var productList = <ProductModel>[].obs;
  var isLoading = true.obs;

  void fetchProductList() async {
    isLoading.value = true;
    final products = await productRepository.fetchproducts();
    productList.value = products;
    isLoading.value = false;
  }

  @override
  void onInit() {
    fetchProductList();
    super.onInit();
  }
}
