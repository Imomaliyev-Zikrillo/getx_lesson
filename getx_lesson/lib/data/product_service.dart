// ignore_for_file: public_member_api_docs, sort_constructors_first
// https://dummyjson.com/products

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:getx_lesson/models/product_model.dart';

class ProductService extends GetxService {
  Dio dio;

  ProductService({required this.dio});

  Future<ProductModel> fetchProducts() async {
    final url = "https://dummyjson.com/products";
    try {
      final response = await dio.get(url);
      if (response.statusCode == 200) {
        return ProductModel.fromJson(response.data);
      }
      throw Exception(response.statusMessage.toString());
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
