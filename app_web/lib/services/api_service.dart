import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:3000'; // localhost para emulador Android

  static Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse('$baseUrl/products'));
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar productos');
    }
  }

  static Future<List<Product>> fetchCart() async {
    final response = await http.get(Uri.parse('$baseUrl/cart'));
    if (response.statusCode == 200) {
      final List<dynamic> jsonList = jsonDecode(response.body);
      return jsonList.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Error al cargar carrito');
    }
  }

  static Future<void> addToCart(int id, int quantity) async {
    final response = await http.post(
      Uri.parse('$baseUrl/cart/add'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'id': id, 'quantity': quantity}),
    );
    if (response.statusCode != 200) {
      throw Exception('Error al agregar al carrito');
    }
  }

  static Future<void> checkout() async {
    final response = await http.post(Uri.parse('$baseUrl/cart/checkout'));
    if (response.statusCode != 200) {
      throw Exception('Error en el pago');
    }
  }
}
