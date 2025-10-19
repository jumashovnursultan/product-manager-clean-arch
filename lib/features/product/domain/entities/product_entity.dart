import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final int? id;
  final String name;

  const ProductEntity({this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}
