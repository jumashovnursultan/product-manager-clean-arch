import 'package:clean_architecture/core/error/failures.dart';
import 'package:clean_architecture/features/product/domain/entities/product_entity.dart';
import 'package:clean_architecture/features/product/domain/repositories/product_repository.dart';
import 'package:dartz/dartz.dart';

class AddProductUseCase {
  final ProductRepository repository;
  const AddProductUseCase(this.repository);

  Future<Either<Failure, void>> call(ProductEntity product) async {
    if (product.name.trim().isEmpty) {
      return Left(ValidationFailure());
    }
    return repository.addProduct(product);
  }
}
