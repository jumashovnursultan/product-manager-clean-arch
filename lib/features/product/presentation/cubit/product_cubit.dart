import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/failure_to_message.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/add_product_usecase.dart';
import '../../domain/usecases/delete_product_usecase.dart';
import '../../domain/usecases/load_products_usecase.dart';
import '../../domain/usecases/update_product_usecase.dart';
import '../bloc/product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final LoadProductsUseCase loadProductsUseCase;
  final AddProductUseCase addProductUseCase;
  final DeleteProductUseCase deleteProductUseCase;
  final UpdateProductUseCase updateProductUseCase;

  ProductCubit({
    required this.loadProductsUseCase,
    required this.addProductUseCase,
    required this.deleteProductUseCase,
    required this.updateProductUseCase,
  }) : super(const ProductInitial());

  Future<void> loadProducts() async {
    emit(const ProductLoading());

    final result = await loadProductsUseCase();

    result.fold(
      (failure) => emit(ProductError(message: mapFailureToMessage(failure))),
      (products) => emit(ProductLoaded(products: products)),
    );
  }

  Future<void> addProduct(String name) async {
    emit(const ProductLoading());

    final product = ProductEntity(name: name);
    final result = await addProductUseCase(product);

    result.fold(
      (failure) => emit(ProductError(message: mapFailureToMessage(failure))),
      (_) => loadProducts(),
    );
  }

  Future<void> updateProduct(int id, String name) async {
    emit(const ProductLoading());

    final result = await updateProductUseCase(
      ProductEntity(id: id, name: name),
    );

    result.fold(
      (failure) => emit(ProductError(message: mapFailureToMessage(failure))),
      (_) => loadProducts(),
    );
  }

  Future<void> deleteProduct(int id) async {
    emit(const ProductLoading());

    final result = await deleteProductUseCase(id);

    result.fold(
      (failure) => emit(ProductError(message: mapFailureToMessage(failure))),
      (_) => loadProducts(),
    );
  }
}
