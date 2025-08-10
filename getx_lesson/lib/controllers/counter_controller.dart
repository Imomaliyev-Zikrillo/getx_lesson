import 'dart:developer';

import 'package:get/get.dart';

/// REACTIVE STATE MANAGEMENT
class CounterController extends GetxController {
  CounterController() {
    log("counter controller created");
  }
  RxInt counter = 0.obs;

  void increment() {
    counter++;
  }
}
