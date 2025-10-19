import 'package:clean_architecture/features/product/data/datasources/product_local_data_source.dart';
import 'package:clean_architecture/features/product/domain/usecases/update_product_usecase.dart';
import 'package:get_it/get_it.dart';
import '../data/datasources/product_remote_data_source.dart';
import '../data/repositories/product_repository_impl.dart';
import '../domain/repositories/product_repository.dart';
import '../domain/usecases/add_product_usecase.dart';
import '../domain/usecases/delete_product_usecase.dart';
import '../domain/usecases/load_products_usecase.dart';

void initProductDependencies(GetIt sl) {
  // Use Cases
  sl.registerLazySingleton(() => LoadProductsUseCase(sl()));
  sl.registerLazySingleton(() => AddProductUseCase(sl()));
  sl.registerLazySingleton(() => DeleteProductUseCase(sl()));
  sl.registerLazySingleton(() => UpdateProductUseCase(sl()));

  // Repository
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(remoteDataSource: sl(), localDataSource: sl()),
  );

  // Data Source
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<ProductLocalDataSource>(
    () => ProductLocalDataSourceImpl(),
  );
}
