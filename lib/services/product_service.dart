import 'dart:convert';

import 'package:http/http.dart'
as http;

import '../config/api_config.dart';
import '../models/product_model.dart';
import '../storage/token_storage.dart';

class ProductService {

  // =========================
  // GET PRODUCTS
  // =========================

  static Future<List<ProductModel>>
  getProducts() async {

    final token =
    await TokenStorage.getToken();

    final response = await http.get(

      Uri.parse(
        "${ApiConfig.baseUrl}/api/products",
      ),

      headers: {

        "Authorization":
        "Bearer $token",

        "Accept":
        "application/json",

      },
    );

    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200) {

      final decoded =
      jsonDecode(response.body);

      final data =
      decoded['data'];

      final List products =
      data['products'];

      return products
          .map((e) =>
          ProductModel.fromJson(e))
          .toList();
    }

    return [];
  }

  // =========================
  // ADD PRODUCT
  // =========================

  static Future<bool> addProduct(
      ProductModel product) async {

    final token =
    await TokenStorage.getToken();

    final response = await http.post(

      Uri.parse(
        "${ApiConfig.baseUrl}/api/products",
      ),

      headers: {

        "Authorization":
        "Bearer $token",

        "Content-Type":
        "application/json",

        "Accept":
        "application/json",

      },

      body: jsonEncode({

        "name":
        product.name,

        "price":
        product.price,

        "description":
        product.description,

      }),
    );

    print(response.statusCode);
    print(response.body);

    return response.statusCode == 200 ||
        response.statusCode == 201;
  }

  // =========================
  // DELETE PRODUCT
  // =========================

  static Future<bool> deleteProduct(
      int id) async {

    final token =
    await TokenStorage.getToken();

    final response =
    await http.delete(

      Uri.parse(
        "${ApiConfig.baseUrl}/api/products/$id",
      ),

      headers: {

        "Authorization":
        "Bearer $token",

        "Accept":
        "application/json",

      },
    );

    print(response.statusCode);
    print(response.body);

    return response.statusCode == 200;
  }
  // =========================
// SUBMIT TUGAS
// =========================

  static Future<bool> submitTugas({

    required String name,
    required double price,
    required String description,
    required String githubUrl,

  }) async {

    final token =
    await TokenStorage.getToken();

    final response =
    await http.post(

      Uri.parse(
        "${ApiConfig.baseUrl}/api/products/submit",
      ),

      headers: {

        "Authorization":
        "Bearer $token",

        "Content-Type":
        "application/json",

        "Accept":
        "application/json",
      },

      body: jsonEncode({

        "name":
        name,

        "price":
        price,

        "description":
        description,

        "github_url":
        githubUrl,
      }),
    );

    print(response.statusCode);
    print(response.body);

    return response.statusCode == 200 ||
        response.statusCode == 201;
  }
}