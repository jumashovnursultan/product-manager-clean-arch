import 'package:clean_architecture/features/product/domain/entities/product_entity.dart';
import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadProductsEvent extends ProductEvent {}

class AddProductEvent extends ProductEvent {
  final String name;
  AddProductEvent({required this.name});

  @override
  List<Object?> get props => [name];
}

class DeleteProductEvent extends ProductEvent {
  final int id;
  DeleteProductEvent({required this.id});

  @override
  List<Object?> get props => [id];
}

class UpdateProductEvent extends ProductEvent {
  final int id;
  final String name;

  UpdateProductEvent({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}
