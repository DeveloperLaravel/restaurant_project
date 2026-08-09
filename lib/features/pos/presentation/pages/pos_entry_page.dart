import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../categories/domain/repositories/category_repository.dart';
import '../../../products/domain/repositories/product_repository.dart';
import '../../../settings/domain/repositories/settings_repository.dart';
import '../bloc/pos_bloc.dart';
import '../bloc/pos_event.dart';
import '../models/pos_product_view_data.dart';
import 'pos_page.dart';

class PosEntryPage extends StatefulWidget {
  const PosEntryPage({
    super.key,
  });

  @override
  State<PosEntryPage> createState() =>
      _PosEntryPageState();
}

class _PosEntryData {
  const _PosEntryData({
    required this.products,
    required this.printAfterSale,
  });

  final List<PosProductViewData> products;
  final bool printAfterSale;
}

class _PosEntryPageState
    extends State<PosEntryPage> {
  late Future<_PosEntryData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_PosEntryData> _load() async {
    final productRepository =
        getIt<ProductRepository>();

    final categoryRepository =
        getIt<CategoryRepository>();

    final settingsRepository =
        getIt<SettingsRepository>();

    final products =
        await productRepository
            .getActiveProducts();

    final categories =
        await categoryRepository
            .getCategories();

    final settings =
        await settingsRepository
            .getSettings();

    final categoryMap = {
      for (final category in categories)
        category.id: category.name,
    };

    return _PosEntryData(
      printAfterSale:
          settings.printAfterSale,
      products: products
          .map(
            (product) =>
                PosProductViewData(
              id: product.id,
              name: product.name,
              priceMilli:
                  product.priceMilli,
              categoryId:
                  product.categoryId,
              categoryName:
                  categoryMap[
                      product.categoryId],
              isAvailable:
                  product.isActive &&
                      product.isAvailable,
            ),
          )
          .toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_PosEntryData>(
      future: _future,
      builder: (
        context,
        snapshot,
      ) {
        if (snapshot.connectionState !=
            ConnectionState.done) {
          return const Scaffold(
            body: Center(
              child:
                  CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            appBar: AppBar(
              title:
                  const Text('نقطة البيع'),
            ),
            body: Center(
              child: Column(
                mainAxisSize:
                    MainAxisSize.min,
                children: [
                  Text(
                    snapshot.error
                        .toString(),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () {
                      setState(() {
                        _future = _load();
                      });
                    },
                    icon: const Icon(
                      Icons.refresh,
                    ),
                    label: const Text(
                      'إعادة المحاولة',
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        final data = snapshot.data!;

        return BlocProvider(
          create: (_) =>
              getIt<PosBloc>()
                ..add(
                  const PosEvent.started(),
                ),
          child: PosPage(
            products:
                data.products,
            printAfterSaleDefault:
                data.printAfterSale,
          ),
        );
      },
    );
  }
}
