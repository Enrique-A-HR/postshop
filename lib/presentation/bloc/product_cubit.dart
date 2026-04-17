import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/product_repository.dart';
import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductRepository repository;

  ProductCubit(this.repository) : super(ProductInitial());

  // Función para cargar los productos
  Future<void> loadProducts() async {
    try {
      emit(ProductLoading()); // Avisamos que estamos cargando
      
      final products = await repository.getProducts();
      
      emit(ProductLoaded(products)); // Avisamos que ya tenemos los datos
    } catch (e) {
      emit(ProductError("No se pudo cargar el catálogo. Intenta de nuevo."));
    }
  }
}
