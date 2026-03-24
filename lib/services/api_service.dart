import 'package:dio/dio.dart';
import '../models/product_model.dart';

class ApiService {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://dummyjson.com",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {"Accept": "application/json"},
    ),
  );

  static Future<List<Product>> getProducts() async {
    try {
      final response = await dio.get("/products");

      final List data = response.data["products"];

      return data.map((e) => Product.fromJson(e)).toList();
    } catch (e) {
      throw Exception("Error fetching products: $e");
    }
  }

  static Future<Product> getProduct(int id) async {
    try {
      final response = await dio.get("/products/$id");

      return Product.fromJson(response.data);
    } catch (e) {
      throw Exception("Error fetching product: $e");
    }
  }
}
