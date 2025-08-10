import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_lesson/controllers/counter_controller.dart';
import 'package:getx_lesson/screens/cart_screen.dart';
import 'package:getx_lesson/screens/products_screen.dart';

/// SIMPLE STATE MANAGEMENT WITH GETX
class SimpleCounterScreen extends StatelessWidget {
  const SimpleCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // .obs => observable
    // RxInt counter = 0.obs;
    // RxString word = "a".obs;
    // final counterController = Get.find<CounterController>();
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              // Get.to(() => ProductsScreen());
              Get.toNamed(CartScreen.path);
            },
            icon: Icon(Icons.shop, size: 30),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // counter++;
          // word.value += "b";
          // counterController.increment();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
