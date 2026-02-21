// import 'package:clean_architecture/core/error/failures.dart';
// import 'package:clean_architecture/features/product/domain/entities/product_entity.dart';
// import 'package:clean_architecture/features/product/domain/repositories/product_repository.dart';
// import 'package:clean_architecture/features/product/domain/usecases/add_product_usecase.dart';
// import 'package:dartz/dartz.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:mocktail/mocktail.dart';

// class MockProductRepository extends Mock implements ProductRepository {}
void main() {}
// void main() {
//   late AddProductUseCase useCase;
//   late MockProductRepository mockRepository;

//   setUpAll(() {
//     registerFallbackValue(const ProductEntity(name: 'fallback'));
//   });

//   setUp(() {
//     mockRepository = MockProductRepository();
//     useCase = AddProductUseCase(mockRepository);
//   });

//   group('AddProductUseCase', () {
//     const testProduct = ProductEntity(name: 'Apple');

//     test('should return ValidationFailure when name is empty', () async {
//       const emptyProduct = ProductEntity(name: '   ');

//       final result = await useCase(emptyProduct);

//       expect(result, equals(Left(ValidationFailure())));
//       verifyNever(() => mockRepository.addProduct(any()));
//     });

//     test('should call repository.addProduct when name is valid', () async {
//       when(
//         () => mockRepository.addProduct(any()),
//       ).thenAnswer((_) async => const Right(null));

//       final result = await useCase(testProduct);

//       verify(() => mockRepository.addProduct(testProduct)).called(1);
//       expect(result, equals(const Right(null)));
//     });

//     test('should return failure when repository returns failure', () async {
//       when(
//         () => mockRepository.addProduct(any()),
//       ).thenAnswer((_) async => Left(ServerFailure()));

//       final result = await useCase(testProduct);

//       expect(result, equals(Left(ServerFailure())));
//     });
//   });
// }
