import 'package:clean_architecture/core/utils/failure_to_message.dart';
import 'package:clean_architecture/features/product/domain/entities/product_entity.dart';
import 'package:clean_architecture/features/product/domain/usecases/add_product_usecase.dart';
import 'package:clean_architecture/features/product/domain/usecases/delete_product_usecase.dart';
import 'package:clean_architecture/features/product/domain/usecases/load_products_usecase.dart';
import 'package:clean_architecture/features/product/domain/usecases/update_product_usecase.dart';
import 'package:clean_architecture/features/product/presentation/bloc/product_event.dart';
import 'package:clean_architecture/features/product/presentation/bloc/product_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final LoadProductsUseCase loadProductsUseCase;
  final AddProductUseCase addProductUseCase;
  final DeleteProductUseCase deleteProductUseCase;
  final UpdateProductUseCase updateProductUseCase;

  ProductBloc({
    required this.loadProductsUseCase,
    required this.addProductUseCase,
    required this.deleteProductUseCase,
    required this.updateProductUseCase,
  }) : super(const ProductInitial()) {
    on<LoadProductsEvent>(_onLoadProducts);
    on<AddProductEvent>(_onAddProduct);
    on<DeleteProductEvent>(_onDeleteProduct);
    on<UpdateProductEvent>(_onUpdateProduct);
  }
  Future<void> _onLoadProducts(
    LoadProductsEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(const ProductLoading());
    final result = await loadProductsUseCase();
    result.fold(
      (failure) => emit(ProductError(message: mapFailureToMessage(failure))),
      (products) => emit(ProductLoaded(products: products)),
    );
  }

  Future<void> _onAddProduct(
    AddProductEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());
    final product = ProductEntity(name: event.name);
    final result = await addProductUseCase(product);

    result.fold(
      (failure) => emit(ProductError(message: mapFailureToMessage(failure))),
      (_) => add(LoadProductsEvent()),
    );
  }

  Future<void> _onDeleteProduct(
    DeleteProductEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());
    final result = await deleteProductUseCase(event.id);
    result.fold(
      (failure) => emit(ProductError(message: mapFailureToMessage(failure))),
      (_) => add(LoadProductsEvent()),
    );
  }

  Future<void> _onUpdateProduct(
    UpdateProductEvent event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());
    final result = await updateProductUseCase(
      ProductEntity(id: event.id, name: event.name),
    );
    result.fold(
      (failure) => emit(ProductError(message: mapFailureToMessage(failure))),
      (_) => add(LoadProductsEvent()),
    );
  }
}
