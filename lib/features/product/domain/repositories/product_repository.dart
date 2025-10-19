import 'package:clean_architecture/core/error/failures.dart';
import 'package:clean_architecture/features/product/domain/entities/product_entity.dart';
import 'package:dartz/dartz.dart';

abstract interface class ProductRepository {
  Future<Either<Failure, List<ProductEntity>>> loadProducts();
  Future<Either<Failure, void>> addProduct(ProductEntity product);
  Future<Either<Failure, void>> deleteProduct(int id);
  Future<Either<Failure, void>> updateProduct(ProductEntity product);
}
