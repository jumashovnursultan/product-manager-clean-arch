import 'package:clean_architecture/core/error/failures.dart';
import 'package:clean_architecture/features/product/domain/repositories/product_repository.dart';
import 'package:dartz/dartz.dart';

class DeleteProductUseCase {
  final ProductRepository repository;
  const DeleteProductUseCase(this.repository);

  Future<Either<Failure, void>> call(int id) {
    return repository.deleteProduct(id);
  }
}
