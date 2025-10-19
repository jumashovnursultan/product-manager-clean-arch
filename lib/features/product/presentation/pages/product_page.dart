import 'package:clean_architecture/features/product/domain/entities/product_entity.dart';
import 'package:clean_architecture/features/product/presentation/cubit/product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../injection_container.dart';
// import '../bloc/product_bloc.dart';
import '../bloc/product_event.dart';
import '../bloc/product_state.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductCubit(
        loadProductsUseCase: sl(),
        addProductUseCase: sl(),
        deleteProductUseCase: sl(),
        updateProductUseCase: sl(),
      )..loadProducts(),
      child: const _ProductPageContent(),
    );
  }
}

class _ProductPageContent extends StatelessWidget {
  const _ProductPageContent();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: BlocBuilder<ProductCubit, ProductState>(
        builder: (context, state) {
          if (state is ProductInitial) {
            return const Center(child: Text('Загрузите продукты'));
          } else if (state is ProductLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ProductError) {
            return Center(child: Text(state.message));
          } else if (state is ProductLoaded) {
            if (state.products.isEmpty) {
              return const Center(child: Text('Список пуст'));
            }
            return ListView.builder(
              itemCount: state.products.length,
              itemBuilder: (context, index) {
                final product = state.products[index];
                return ListTile(
                  title: Text(product.name),
                  subtitle: Text('ID: ${product.id}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _showEditDialog(context, product),
                      ),

                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          context.read<ProductCubit>().deleteProduct(
                            product.id!,
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showEditDialog(BuildContext context, ProductEntity product) {
    final controller = TextEditingController(
      text: product.name,
    ); // Предзаполнено

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Редактировать продукт'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Название'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Отмена'),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                context.read<ProductCubit>().updateProduct(
                  product.id!,
                  controller.text,
                );
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('Сохранить'),
          ),
        ],
      ),
    );
  }

  void _showAddDialog(BuildContext context) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Добавить продукт'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Название'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Отмена'),
          ),
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                context.read<ProductCubit>().addProduct(controller.text);
                // add(
                //   AddProductEvent(name: controller.text),
                // );
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('Добавить'),
          ),
        ],
      ),
    );
  }
}
