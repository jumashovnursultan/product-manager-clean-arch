import 'package:clean_architecture/core/error/failures.dart';
import 'package:clean_architecture/features/product/domain/entities/product_entity.dart';
import 'package:clean_architecture/features/product/domain/repositories/product_repository.dart';
import 'package:dartz/dartz.dart';

class LoadProductsUseCase {
  final ProductRepository repository;
  const LoadProductsUseCase(this.repository);

  Future<Either<Failure, List<ProductEntity>>> call() {
    return repository.loadProducts();
  }
}
