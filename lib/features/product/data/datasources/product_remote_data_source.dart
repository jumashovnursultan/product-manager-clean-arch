import 'package:clean_architecture/core/error/exceptions.dart';
import 'package:clean_architecture/features/product/data/models/product_model.dart';

abstract interface class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
  Future<void> addProduct(ProductModel product);
  Future<void> deleteProduct(int id);
  Future<void> updateProduct(ProductModel product);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final List<ProductModel> _products = [];

  @override
  Future<List<ProductModel>> getProducts() async {
    await Future.delayed(Duration(seconds: 1));

    return List.from(_products);
  }

  @override
  Future<void> addProduct(ProductModel product) async {
    await Future.delayed(Duration(seconds: 1));

    final newProduct = ProductModel(
      id: _products.length + 1,
      name: product.name,
    );
    _products.add(newProduct);
  }

  @override
  Future<void> deleteProduct(int id) async {
    await Future.delayed(Duration(seconds: 1));
    final index = _products.indexWhere((e) => e.id == id);

    if (index == -1) {
      throw ServerException();
    }

    _products.removeAt(index);
  }

  @override
  Future<void> updateProduct(ProductModel product) async {
    await Future.delayed(Duration(seconds: 1));
    final index = _products.indexWhere((e) => e.id == product.id);
    if (index == -1) {
      throw ServerException();
    }
    _products[index] = product;
  }
}
