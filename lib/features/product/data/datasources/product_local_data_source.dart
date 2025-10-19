import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/error/exceptions.dart';
import '../models/product_model.dart';

abstract interface class ProductLocalDataSource {
  Future<List<ProductModel>> getCachedProducts();
  Future<void> cacheProducts(List<ProductModel> products);
}

class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  static const String boxName = 'products';

  @override
  Future<List<ProductModel>> getCachedProducts() async {
    final box = await Hive.openBox<Map>(boxName);

    if (box.isEmpty) {
      throw CacheException();
    }

    final List<ProductModel> products = [];
    for (var item in box.values) {
      final json = Map<String, dynamic>.from(item);
      products.add(ProductModel.fromJson(json));
    }

    return products;
  }

  @override
  Future<void> cacheProducts(List<ProductModel> products) async {
    final box = await Hive.openBox<Map>(boxName);

    // await box.clear();

    for (var product in products) {
      await box.add(product.toJson());
    }
  }
}
