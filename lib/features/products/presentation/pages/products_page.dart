import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../bloc/product_bloc.dart';
import '../bloc/product_event.dart';
import '../bloc/product_state.dart';
import '../widgets/product_card.dart';
import '../widgets/product_form_dialog.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({
    required this.categories,
    super.key,
  });

  final Map<int, String> categories;

  Future<void> _openForm(
    BuildContext context, {
    Product? product,
  }) async {
    if (categories.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('أضف تصنيفًا أولاً قبل إضافة المنتج'),
        ),
      );
      return;
    }

    final result = await showDialog<ProductFormResult>(
      context: context,
      barrierDismissible: false,
      builder: (_) => ProductFormDialog(
        categories: categories,
        product: product,
      ),
    );

    if (result == null || !context.mounted) return;

    if (product == null) {
      context.read<ProductBloc>().add(
            ProductEvent.createRequested(
              name: result.name,
              categoryId: result.categoryId,
              priceMilli: result.priceMilli,
              imagePath: result.imagePath,
              barcode: result.barcode,
              description: result.description,
              sortOrder: result.sortOrder,
            ),
          );
    } else {
      context.read<ProductBloc>().add(
            ProductEvent.updateRequested(
              product.copyWith(
                name: result.name,
                categoryId: result.categoryId,
                priceMilli: result.priceMilli,
                imagePath: result.imagePath,
                barcode: result.barcode,
                description: result.description,
                sortOrder: result.sortOrder,
              ),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductBloc, ProductState>(
      listener: (context, state) {
        final message = state.errorMessage ?? state.successMessage;
        if (message != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text(message)),
            );
        }
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('المنتجات'),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: state.isWorking ? null : () => _openForm(context),
            icon: const Icon(Icons.add),
            label: const Text('إضافة منتج'),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  onChanged: (value) {
                    context.read<ProductBloc>().add(
                          ProductEvent.searchChanged(value),
                        );
                  },
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'بحث بالاسم أو الباركود',
                  ),
                ),
              ),
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    ChoiceChip(
                      label: const Text('الكل'),
                      selected: state.categoryId == null,
                      onSelected: (_) {
                        context.read<ProductBloc>().add(
                              const ProductEvent.categoryChanged(null),
                            );
                      },
                    ),
                    const SizedBox(width: 8),
                    ...categories.entries.map(
                      (entry) => Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: ChoiceChip(
                          label: Text(entry.value),
                          selected: state.categoryId == entry.key,
                          onSelected: (_) {
                            context.read<ProductBloc>().add(
                                  ProductEvent.categoryChanged(entry.key),
                                );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: state.isLoading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : state.visibleProducts.isEmpty
                        ? const Center(
                            child: Text('لا توجد منتجات'),
                          )
                        : LayoutBuilder(
                            builder: (context, constraints) {
                              final columns = constraints.maxWidth >= 1200
                                  ? 4
                                  : constraints.maxWidth >= 800
                                      ? 3
                                      : constraints.maxWidth >= 520
                                          ? 2
                                          : 1;

                              return GridView.builder(
                                padding: const EdgeInsets.all(16),
                                itemCount: state.visibleProducts.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: columns,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: .82,
                                ),
                                itemBuilder: (context, index) {
                                  final product =
                                      state.visibleProducts[index];

                                  return ProductCard(
                                    product: product,
                                    categoryName:
                                        categories[product.categoryId] ??
                                            'بدون تصنيف',
                                    onEdit: () =>
                                        _openForm(context, product: product),
                                    onDelete: () {
                                      context.read<ProductBloc>().add(
                                            ProductEvent.deleteRequested(
                                              product.id,
                                            ),
                                          );
                                    },
                                    onStatus: (value) {
                                      context.read<ProductBloc>().add(
                                            ProductEvent.statusChanged(
                                              product.id,
                                              value,
                                            ),
                                          );
                                    },
                                    onAvailability: (value) {
                                      context.read<ProductBloc>().add(
                                            ProductEvent.availabilityChanged(
                                              product.id,
                                              value,
                                            ),
                                          );
                                    },
                                  );
                                },
                              );
                            },
                          ),
              ),
            ],
          ),
        );
      },
    );
  }
}
