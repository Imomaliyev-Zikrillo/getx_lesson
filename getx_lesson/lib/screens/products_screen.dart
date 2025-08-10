import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:getx_lesson/controllers/counter_controller.dart';
import 'package:getx_lesson/controllers/product_controller.dart';
import 'package:getx_lesson/screens/cart_screen.dart';

class ProductsScreen extends StatelessWidget {
  ProductsScreen({super.key});

  GetStorage box = GetStorage();

  void showDialogCustom() {
    Get.defaultDialog(
      title: "Foydalanuvchi haqida",
      content: Column(
        children: [
          Text("Ism: Sunnat Amirov"),
          Text("Yoshi: 25"),
          SizedBox(height: 10),
          ElevatedButton(onPressed: () => Get.back(), child: Text("Yopish")),
        ],
      ),
    );
  }

  void showBottomSheet() {
    box.write('firstTimer', "true");
    Get.bottomSheet(
      Container(
        width: double.infinity,
        padding: EdgeInsets.all(20),
        height: 200,
        color: Colors.white,
        child: Column(
          children: [
            Text("Bu BottomSheet"),
            SizedBox(height: 10),
            ElevatedButton(onPressed: () => Get.back(), child: Text("Yopish")),
          ],
        ),
      ),
    );
  }

  Locale selectedLocale = Get.locale ?? Locale("uz", "UZ");

  @override
  Widget build(BuildContext context) {
    final productController = Get.find<ProductController>();
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        leading: PopupMenuButton<Locale>(
          initialValue: selectedLocale,
          onSelected: (Locale locale) {
            selectedLocale = locale;
            Get.updateLocale(locale);
            box.write("locale", locale.languageCode);
          },
          itemBuilder: (context) => [
            PopupMenuItem(value: Locale("uz", "UZ"), child: Text("Uzbek")),
            PopupMenuItem(value: Locale("en", "US"), child: Text("English")),
          ],
        ),
        actions: [
  IconButton(
    onPressed: () {
      Get.to(() => CartScreen()); // Savatcha ekraniga o'tadi
    },
    icon: Icon(Icons.add_shopping_cart),
  ),
],

        title: Text(
          'products'.tr,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: Obx(
        () => productController.isLoading.value
            ? const Center(child: CircularProgressIndicator.adaptive())
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: productController.products.length,
                itemBuilder: (context, index) {
                  final product = productController.products[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Stack(
                            alignment: Alignment.topRight,
                            children: [
                              CachedNetworkImage(
                                imageUrl: product.thumbnail ?? '',
                                height: 200,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                placeholder: (context, url) => const Center(
                                  child: CircularProgressIndicator(),
                                ),
                                errorWidget: (context, url, error) =>
                                    const Icon(Icons.error),
                              ),
                              GetBuilder<ProductController>(
                                builder: (controller) => Positioned(
                                  right: 10,
                                  top: 10,
                                  child: IconButton.filled(
                                    onPressed: () {
                                      controller.isAlreadyInsideCart(product)
                                          ? controller.removeFromCart(product)
                                          : controller.addToCart(product);
                                    },
                                    icon: Icon(
                                      controller.isAlreadyInsideCart(product)
                                          ? Icons.check
                                          : Icons.shopping_bag,

                                      color:
                                          controller.isAlreadyInsideCart(
                                            product,
                                          )
                                          ? Colors.green
                                          : Colors.amber,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.title ?? 'Untitled',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                product.description ?? '',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "\$${product.price?.toStringAsFixed(2) ?? '--'}",
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green,
                                    ),
                                  ),
                                  if (product.rating != null)
                                    RatingBarIndicator(
                                      rating: product.rating!,
                                      itemBuilder: (context, _) => const Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                      ),
                                      itemCount: 5,
                                      itemSize: 20,
                                      direction: Axis.horizontal,
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}
