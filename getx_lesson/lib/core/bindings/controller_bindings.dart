import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:getx_lesson/controllers/counter_controller.dart';
import 'package:getx_lesson/controllers/product_controller.dart';
import 'package:getx_lesson/data/product_service.dart';

/// Get.lazyPut => kerak paytda dependency yaratiladi
/// Get.put => app ochilishi bilan yaratiladi
/// Get.find => yaratilgan dependencyni topib beradi
class ControllerBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Dio>(() => Dio());
    Get.lazyPut<ProductService>(() => ProductService(dio: Get.find<Dio>()));
    Get.lazyPut(() => CounterController());
    Get.lazyPut(
      () => ProductController(productService: Get.find<ProductService>()),
    );
  }
}
