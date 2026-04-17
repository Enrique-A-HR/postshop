import '../../domain/entities/product.dart';

class ProductModel extends Product {
  ProductModel({
    required super.id,
    required super.name,
    required super.category,
    required super.price,
    required super.rating,
    required super.inStock,
    required super.imageUrl,
  });

  // El "Factory" que te piden para mapear el JSON
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      inStock: json['inStock'],
      imageUrl: json['imageUrl'],
    );
  }
}