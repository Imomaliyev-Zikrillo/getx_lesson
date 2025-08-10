import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_lesson/controllers/product_controller.dart';
import 'package:getx_lesson/models/product_model.dart';

class CartScreen extends StatelessWidget {

  static const path ='/cart';

  final ProductController controller = Get.find<ProductController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Savatcha")),
      body: Obx(() {
        if (controller.cartProducts.isEmpty) {
          return Center(child: Text("Savatcha bo‘sh"));
        }
        return Column(
          children: [
            Expanded(
              child: ListView(
                children: controller.cartProducts.entries.map((entry) {
                  final Product product = entry.key;
                  final int quantity = entry.value;
                  return ListTile(
                    leading: Image.network(product.thumbnail ?? '',
                        width: 50, height: 50, fit: BoxFit.cover),
                    title: Text(product.title ?? 'No title'),
                    subtitle: Text(
                        "\$${product.price} x $quantity = \$${(product.price ?? 0) * quantity}"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.remove),
                          onPressed: () => controller.removeFromCart(product),
                        ),
                        Text(quantity.toString()),
                        IconButton(
                          icon: Icon(Icons.add),
                          onPressed: () => controller.addToCart(product),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => controller.deleteFromCart(product),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                "Jami: \$${controller.totalPrice.toStringAsFixed(2)}",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            )
          ],
        );
      }),
    );
  }
}
