import 'package:clean_architecture/features/product/domain/entities/product_entity.dart';

class ProductModel {
  final int? id;
  final String name;
  const ProductModel({this.id, required this.name});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    if (!json.containsKey('name')) {
      throw FormatException('Missing required field: name');
    }

    return ProductModel(id: json['id'] as int?, name: json['name'] as String);
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name};

  ProductEntity toEntity() => ProductEntity(id: id, name: name);

  factory ProductModel.fromEntity(ProductEntity entity) =>
      ProductModel(id: entity.id, name: entity.name);
}
