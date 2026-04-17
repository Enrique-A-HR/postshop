import '../../domain/entities/product.dart';

abstract class ProductState {}

// 1. Estado inicial
class ProductInitial extends ProductState {}

// 2. Estado: Cargando datos
class ProductLoading extends ProductState {}

// 3. Estado: Éxito (Tenemos la lista)
class ProductLoaded extends ProductState {
  final List<Product> products;
  ProductLoaded(this.products);
}

// 4. Estado: Error
class ProductError extends ProductState {
  final String message;
  ProductError(this.message);
}