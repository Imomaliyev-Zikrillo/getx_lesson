import 'package:flutter/material.dart' show Colors, Curves;
import 'package:get/get.dart';

import 'package:getx_lesson/data/product_service.dart';
import 'package:getx_lesson/models/product_model.dart';

class ProductController extends GetxController {
  RxList<Product> products = <Product>[].obs;

  RxMap<Product, int> cartProducts = <Product, int>{}.obs;

  bool isAlreadyInsideCart(Product product) {
    return cartProducts.containsKey(product);
  }

  void addToCart(Product product) {
    if (cartProducts.containsKey(product)) {
      cartProducts[product] = cartProducts[product]! + 1;
    } else {
      cartProducts[product] = 1;
    }
    Get.snackbar(
      "Successful",
      "${product.title} savatchaga qo‘shildi ✅",
    );
    update();
  }

  void removeFromCart(Product product) {
    if (!cartProducts.containsKey(product)) return;

    if (cartProducts[product]! > 1) {
      cartProducts[product] = cartProducts[product]! - 1;
    } else {
      cartProducts.remove(product);
    }
    Get.snackbar(
      backgroundColor: Colors.red,
      reverseAnimationCurve: Curves.bounceOut,
      "Removed",
      "${product.title} savatchadan o‘chirildi 🗑️",
    );
    update();
  }

  void deleteFromCart(Product product) {
    cartProducts.remove(product);
    update();
  }

  double get totalPrice {
    double total = 0;
    cartProducts.forEach((product, quantity) {
      total += (product.price ?? 0) * quantity;
    });
    return total;
  }

  RxBool isLoading = false.obs;
  RxString error = "".obs;

  final ProductService productService;

  ProductController({required this.productService});

  Future<void> getProducts() async {
    isLoading.value = true;
    try {
      final productsData = await productService.fetchProducts();
      products.addAll(productsData.products!.toList());
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() async {
    super.onInit();
    await getProducts();
  }
}
