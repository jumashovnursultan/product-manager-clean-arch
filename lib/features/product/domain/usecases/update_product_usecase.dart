import 'package:clean_architecture/core/error/failures.dart';
import 'package:clean_architecture/features/product/domain/entities/product_entity.dart';
import 'package:clean_architecture/features/product/domain/repositories/product_repository.dart';
import 'package:dartz/dartz.dart';

class UpdateProductUseCase {
  final ProductRepository repository;
  const UpdateProductUseCase(this.repository);

  Future<Either<Failure, void>> call(ProductEntity product) async {
    if (product.id == null) {
      return Left(ValidationFailure());
    }
    if (product.name.trim().isEmpty) {
      return Left(ValidationFailure());
    }
    return repository.updateProduct(product);
  }
}
