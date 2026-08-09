import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/money_formatter.dart';
import '../../../orders/domain/entities/order_type.dart';
import '../bloc/pos_bloc.dart';
import '../bloc/pos_event.dart';
import '../bloc/pos_state.dart';
import '../models/pos_product_view_data.dart';
import '../widgets/discount_dialog.dart';
import '../widgets/payment_dialog.dart';
import '../widgets/pos_cart_item_tile.dart';
import '../widgets/pos_product_card.dart';
import '../widgets/pos_totals_card.dart';

class PosPage extends StatefulWidget {
  const PosPage({
    required this.products,
    required this.printAfterSaleDefault,
    super.key,
  });

  final List<PosProductViewData> products;
  final bool printAfterSaleDefault;

  @override
  State<PosPage> createState() => _PosPageState();
}

class _PosPageState extends State<PosPage> {
  final _search = TextEditingController();
  String? _category;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<String> get _categories {
    final values = widget.products
        .map((e) => e.categoryName)
        .whereType<String>()
        .where((e) => e.trim().isNotEmpty)
        .toSet()
        .toList();

    values.sort();
    return values;
  }

  List<PosProductViewData> get _filteredProducts {
    final query = _search.text.trim().toLowerCase();

    return widget.products.where((product) {
      final queryOk =
          query.isEmpty ||
          product.name.toLowerCase().contains(query);

      final categoryOk =
          _category == null ||
          product.categoryName == _category;

      return queryOk && categoryOk;
    }).toList();
  }

  Future<void> _openDiscount() async {
    final bloc = context.read<PosBloc>();

    final value = await showDialog<int>(
      context: context,
      builder: (_) => DiscountDialog(
        currentMilli: bloc.state.totals.discountMilli,
      ),
    );

    if (value != null && mounted) {
      bloc.add(
        PosEvent.discountChanged(value),
      );
    }
  }

  Future<void> _openPayment() async {
    final bloc = context.read<PosBloc>();

    if (bloc.state.cart.isEmpty) return;

    final result =
        await showDialog<PosPaymentResult>(
      context: context,
      builder: (_) => PaymentDialog(
        totalMilli: bloc.state.totals.totalMilli,
        printAfterSaleDefault:
            widget.printAfterSaleDefault,
      ),
    );

    if (result == null || !mounted) return;

    bloc
      ..add(
        PosEvent.paymentMethodChanged(
          result.paymentMethod,
        ),
      )
      ..add(
        PosEvent.receivedChanged(
          result.receivedMilli,
        ),
      )
      ..add(
        PosEvent.checkoutRequested(
          printAfterSave:
              result.printAfterSave,
        ),
      );
  }

  Future<void> _editNote(
    int productId,
    String? current,
  ) async {
    final controller =
        TextEditingController(text: current);

    final result =
        await showDialog<String?>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'ملاحظة على الصنف',
          ),
          content: TextField(
            controller: controller,
            autofocus: true,
            maxLines: 3,
            decoration: const InputDecoration(
              hintText: 'مثال: بدون بصل',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () =>
                  Navigator.pop(
                dialogContext,
                controller.text.trim(),
              ),
              child: const Text('حفظ'),
            ),
          ],
        );
      },
    );

    controller.dispose();

    if (!mounted) return;

    context.read<PosBloc>().add(
          PosEvent.itemNoteChanged(
            productId: productId,
            notes: result,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PosBloc, PosState>(
      listener: (context, state) {
        if (state.status ==
            PosProcessStatus.success) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  state.lastOrder
                              ?.invoiceNumber
                              .isNotEmpty ==
                          true
                      ? 'تم حفظ الفاتورة ${state.lastOrder!.invoiceNumber}'
                      : 'تم حفظ الفاتورة بنجاح',
                ),
              ),
            );
        }

        if (state.status ==
                PosProcessStatus.failure &&
            state.message != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.message!),
                backgroundColor:
                    Theme.of(context)
                        .colorScheme
                        .error,
              ),
            );
        }
      },
      builder: (context, state) {
        final busy =
            state.status ==
                PosProcessStatus.saving ||
            state.status ==
                PosProcessStatus.printing;

        return Scaffold(
          appBar: AppBar(
            title: const Text('نقطة البيع'),
          ),
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wide =
                    constraints.maxWidth >= 950;

                final productsArea =
                    _ProductsArea(
                  products:
                      _filteredProducts,
                  categories:
                      _categories,
                  selectedCategory:
                      _category,
                  searchController:
                      _search,
                  onSearchChanged: (_) =>
                      setState(() {}),
                  onCategoryChanged:
                      (value) => setState(
                    () => _category = value,
                  ),
                  onProductTap:
                      (product) {
                    context
                        .read<PosBloc>()
                        .add(
                          PosEvent.productAdded(
                            productId:
                                product.id,
                            productName:
                                product.name,
                            unitPriceMilli:
                                product.priceMilli,
                          ),
                        );
                  },
                );

                final cartArea =
                    _CartArea(
                  state: state,
                  busy: busy,
                  onDiscount:
                      _openDiscount,
                  onPay:
                      _openPayment,
                  onClear: () => context
                      .read<PosBloc>()
                      .add(
                        const PosEvent
                            .clearRequested(),
                      ),
                  onNote: (item) =>
                      _editNote(
                    item.productId,
                    item.notes,
                  ),
                );

                if (wide) {
                  return Row(
                    children: [
                      Expanded(
                        flex: 7,
                        child: productsArea,
                      ),
                      SizedBox(
                        width: 440,
                        child: cartArea,
                      ),
                    ],
                  );
                }

                return Column(
                  children: [
                    Expanded(
                      child: productsArea,
                    ),
                    SizedBox(
                      height: 410,
                      child: cartArea,
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class _ProductsArea extends StatelessWidget {
  const _ProductsArea({
    required this.products,
    required this.categories,
    required this.selectedCategory,
    required this.searchController,
    required this.onSearchChanged,
    required this.onCategoryChanged,
    required this.onProductTap,
  });

  final List<PosProductViewData> products;
  final List<String> categories;
  final String? selectedCategory;
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String?> onCategoryChanged;
  final ValueChanged<PosProductViewData> onProductTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: searchController,
            onChanged: onSearchChanged,
            decoration: InputDecoration(
              hintText: 'بحث عن منتج...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon:
                  searchController.text.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            searchController.clear();
                            onSearchChanged('');
                          },
                          icon: const Icon(Icons.close),
                        )
                      : null,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 42,
            child: ListView(
              scrollDirection:
                  Axis.horizontal,
              children: [
                ChoiceChip(
                  label: const Text('الكل'),
                  selected:
                      selectedCategory == null,
                  onSelected: (_) =>
                      onCategoryChanged(null),
                ),
                const SizedBox(width: 8),
                ...categories.map(
                  (category) => Padding(
                    padding:
                        const EdgeInsets.only(
                      left: 8,
                    ),
                    child: ChoiceChip(
                      label: Text(category),
                      selected:
                          selectedCategory ==
                              category,
                      onSelected: (_) =>
                          onCategoryChanged(
                        category,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: LayoutBuilder(
              builder: (
                context,
                constraints,
              ) {
                var count = 2;

                if (constraints.maxWidth >=
                    1100) {
                  count = 5;
                } else if (constraints
                        .maxWidth >=
                    820) {
                  count = 4;
                } else if (constraints
                        .maxWidth >=
                    540) {
                  count = 3;
                }

                if (products.isEmpty) {
                  return const Center(
                    child:
                        Text('لا توجد منتجات'),
                  );
                }

                return GridView.builder(
                  itemCount: products.length,
                  gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: count,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1.08,
                  ),
                  itemBuilder: (
                    context,
                    index,
                  ) {
                    final product =
                        products[index];

                    return PosProductCard(
                      name: product.name,
                      price:
                          MoneyFormatter.format(
                        product.priceMilli,
                      ),
                      isAvailable:
                          product.isAvailable,
                      onTap: () =>
                          onProductTap(
                        product,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CartArea extends StatelessWidget {
  const _CartArea({
    required this.state,
    required this.busy,
    required this.onDiscount,
    required this.onPay,
    required this.onClear,
    required this.onNote,
  });

  final PosState state;
  final bool busy;
  final VoidCallback onDiscount;
  final VoidCallback onPay;
  final VoidCallback onClear;
  final ValueChanged<dynamic> onNote;

  @override
  Widget build(BuildContext context) {
    return Material(
      color:
          Theme.of(context).colorScheme.surface,
      elevation: 2,
      child: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.fromLTRB(
              16,
              12,
              8,
              8,
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'الطلب الحالي',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ),
                Text('${state.itemsCount}'),
                IconButton(
                  onPressed:
                      state.cart.isEmpty ||
                              busy
                          ? null
                          : onClear,
                  icon: const Icon(
                    Icons.delete_sweep_outlined,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 12,
            ),
            child:
                SegmentedButton<OrderType>(
              showSelectedIcon: false,
              segments: const [
                ButtonSegment(
                  value:
                      OrderType.dineIn,
                  label: Text('محلي'),
                ),
                ButtonSegment(
                  value:
                      OrderType.takeaway,
                  label: Text('سفري'),
                ),
                ButtonSegment(
                  value:
                      OrderType.delivery,
                  label: Text('توصيل'),
                ),
              ],
              selected: {state.orderType},
              onSelectionChanged: busy
                  ? null
                  : (value) {
                      context
                          .read<PosBloc>()
                          .add(
                            PosEvent
                                .orderTypeChanged(
                              value.first,
                            ),
                          );
                    },
            ),
          ),
          const Divider(),
          Expanded(
            child: state.cart.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize:
                          MainAxisSize.min,
                      children: [
                        Icon(
                          Icons
                              .shopping_cart_outlined,
                          size: 60,
                          color:
                              Colors.black26,
                        ),
                        SizedBox(height: 10),
                        Text('السلة فارغة'),
                      ],
                    ),
                  )
                : ListView.separated(
                    itemCount:
                        state.cart.length,
                    separatorBuilder:
                        // ignore: unnecessary_underscores
                        (_, __) =>
                            const Divider(
                      height: 1,
                    ),
                    itemBuilder: (
                      context,
                      index,
                    ) {
                      final item =
                          state.cart[index];

                      return PosCartItemTile(
                        item: item,
                        money:
                            MoneyFormatter
                                .format,
                        onIncrease: () =>
                            context
                                .read<
                                    PosBloc>()
                                .add(
                                  PosEvent
                                      .quantityIncreased(
                                    item.productId,
                                  ),
                                ),
                        onDecrease: () =>
                            context
                                .read<
                                    PosBloc>()
                                .add(
                                  PosEvent
                                      .quantityDecreased(
                                    item.productId,
                                  ),
                                ),
                        onRemove: () =>
                            context
                                .read<
                                    PosBloc>()
                                .add(
                                  PosEvent
                                      .itemRemoved(
                                    item.productId,
                                  ),
                                ),
                        onNote: () =>
                            onNote(item),
                      );
                    },
                  ),
          ),
          const Divider(height: 1),
          Padding(
            padding:
                const EdgeInsets.all(16),
            child: Column(
              children: [
                PosTotalsCard(
                  totals: state.totals,
                  money:
                      MoneyFormatter.format,
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child:
                          OutlinedButton.icon(
                        onPressed:
                            state.cart
                                        .isEmpty ||
                                    busy
                                ? null
                                : onDiscount,
                        icon: const Icon(
                          Icons.percent,
                        ),
                        label:
                            const Text('خصم'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child:
                          FilledButton.icon(
                        onPressed:
                            state.cart
                                        .isEmpty ||
                                    busy
                                ? null
                                : onPay,
                        icon: busy
                            ? const SizedBox
                                .square(
                                dimension: 18,
                                child:
                                    CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(
                                Icons
                                    .payments_outlined,
                              ),
                        label: Text(
                          state.status ==
                                  PosProcessStatus
                                      .printing
                              ? 'جاري الطباعة...'
                              : state.status ==
                                      PosProcessStatus
                                          .saving
                                  ? 'جاري الحفظ...'
                                  : 'دفع وطباعة',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
