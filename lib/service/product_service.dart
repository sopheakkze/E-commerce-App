import 'dart:convert';
import 'package:app/models/products.dart';
import 'package:http/http.dart' as http;

class ProductService {
  final String apiUrl = 'https://fakestoreapi.com/products';

  Future<List<Products>> fetchProducts() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      List jsonData = json.decode(response.body);

      print("API SUCCESS: ${jsonData.length}");

      return jsonData
          .map((product) => Products.fromJson(product))
          .toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
}