import 'package:clean_architecture/core/error/exceptions.dart';
import 'package:clean_architecture/core/error/failures.dart';
import 'package:clean_architecture/features/product/data/datasources/product_local_data_source.dart';
import 'package:clean_architecture/features/product/data/datasources/product_remote_data_source.dart';
import 'package:clean_architecture/features/product/data/models/product_model.dart';
import 'package:clean_architecture/features/product/domain/entities/product_entity.dart';
import 'package:clean_architecture/features/product/domain/repositories/product_repository.dart';
import 'package:dartz/dartz.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final ProductLocalDataSource localDataSource;

  const ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<ProductEntity>>> loadProducts() async {
    try {
      final remoteProducts = await remoteDataSource.getProducts();
      await localDataSource.cacheProducts(remoteProducts);
      final entities = remoteProducts.map((model) => model.toEntity()).toList();
      return Right(entities);
    } on ServerException {
      try {
        final cachedProducts = await localDataSource.getCachedProducts();
        final entities = cachedProducts
            .map((model) => model.toEntity())
            .toList();
        return Right(entities);
      } on CacheException {
        return Left(CacheFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> addProduct(ProductEntity product) async {
    try {
      await remoteDataSource.addProduct(ProductModel.fromEntity(product));

      return const Right(null);
    } on ServerException {
      try {
        await localDataSource.cacheProducts([ProductModel.fromEntity(product)]);
        return Right(null);
      } on CacheException {
        return Left(CacheFailure());
      }
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteProduct(int id) async {
    try {
      await remoteDataSource.deleteProduct(id);

      return const Right(null);
    } on ServerException {
      return Left(ServerFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> updateProduct(ProductEntity product) async {
    try {
      await remoteDataSource.updateProduct(ProductModel.fromEntity(product));

      return const Right(null);
    } on ServerException {
      return Left(ServerFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
