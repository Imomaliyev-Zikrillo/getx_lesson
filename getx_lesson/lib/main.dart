import 'package:flutter/material.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:getx_lesson/core/app/localization/app_localization.dart';
import 'package:getx_lesson/core/bindings/controller_bindings.dart';
import 'package:getx_lesson/screens/cart_screen.dart';
import 'package:getx_lesson/screens/products_screen.dart';
import 'package:getx_lesson/core/app/extensions/string_ext.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  final String locale = GetStorage().read("locale") ?? "uz";

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      localizationsDelegates: [],
      translations: Messages(),
      locale: locale.toCustomLocale(),
      fallbackLocale: Locale("en", "US"),
      getPages: [GetPage(name: CartScreen.path, page: () => CartScreen()),
       GetPage(name: CartScreen.path, page: () => CartScreen())],
      initialBinding: ControllerBindings(),
      home: ProductsScreen(),
    );
  }
}
