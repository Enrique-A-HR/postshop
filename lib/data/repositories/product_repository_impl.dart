import 'dart:convert';
import 'package:flutter/services.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  @override
  Future<List<Product>> getProducts() async {
    try {
      // Simulamos un retraso para que se vea el indicador de carga
      await Future.delayed(const Duration(seconds: 2));
      
      final String response = await rootBundle.loadString('assets/products.json');
      final List<dynamic> data = json.decode(response);
      
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } catch (e) {
      throw Exception("Error al cargar los productos");
    }
  }
}