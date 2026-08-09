import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../bloc/product_bloc.dart';
import '../bloc/product_event.dart';
import 'products_page.dart';

class ProductsEntryPage extends StatefulWidget {
  const ProductsEntryPage({super.key});

  @override
  State<ProductsEntryPage> createState() => _ProductsEntryPageState();
}

class _ProductsEntryPageState extends State<ProductsEntryPage> {
  late Future<Map<int, String>> _future;

  @override
  void initState() {
    super.initState();
    _future = _loadCategories();
  }

  Future<Map<int, String>> _loadCategories() async {
    final categories =
        await getIt<CategoryRepository>().getCategories();

    return {
      for (final category in categories)
        category.id: category.name,
    };
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<int, String>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text(snapshot.error.toString())),
          );
        }

        return BlocProvider(
          create: (_) => getIt<ProductBloc>()
            ..add(
              const ProductEvent.loadRequested(),
            ),
          child: ProductsPage(
            categories: snapshot.data ?? const {},
          ),
        );
      },
    );
  }
}
