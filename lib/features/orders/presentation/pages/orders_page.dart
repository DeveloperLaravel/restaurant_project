import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/order_bloc.dart';
import '../bloc/order_event.dart';
import '../bloc/order_state.dart';
import '../widgets/order_card.dart';
import '../widgets/order_search_field.dart';
import '../widgets/orders_empty_view.dart';
import 'order_details_page.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  Future<void> _confirmDelete(BuildContext context, int id) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف الطلب'),
        content: const Text('سيتم حذف الفاتورة وعناصرها نهائيًا. هل تريد المتابعة؟'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('إلغاء')),
          FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('حذف')),
        ],
      ),
    );
    if (ok == true && context.mounted) {
      context.read<OrderBloc>().add(OrderEvent.deleteRequested(id));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrderBloc, OrderState>(
      listener: (context, state) {
        state.whenOrNull(
          success: (message) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message))),
          failure: (message) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message))),
        );
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('الطلبات والفواتير'),
            actions: [
              TextButton.icon(
                onPressed: () => context.read<OrderBloc>().add(const OrderEvent.todayRequested()),
                icon: const Icon(Icons.today_outlined),
                label: const Text('اليوم'),
              ),
              IconButton(
                tooltip: 'كل الطلبات',
                onPressed: () => context.read<OrderBloc>().add(const OrderEvent.loadRequested()),
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                OrderSearchField(
                  onChanged: (value) => context.read<OrderBloc>().add(OrderEvent.searchChanged(value)),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: state.maybeWhen(
                    loading: () => const Center(child: CircularProgressIndicator()),
                    loaded: (orders, searchQuery, todayOnly) {
                      if (orders.isEmpty) return const OrdersEmptyView();
                      return ListView.separated(
                        itemCount: orders.length,
                        // ignore: unnecessary_underscores
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final order = orders[index];
                          return OrderCard(
                            order: order,
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => OrderDetailsPage(order: order)),
                            ),
                            onCancel: () => context.read<OrderBloc>().add(OrderEvent.cancelRequested(order.id)),
                            onDelete: () => _confirmDelete(context, order.id),
                          );
                        },
                      );
                    },
                    failure: (message) => Center(child: Text(message)),
                    orElse: () => const Center(child: CircularProgressIndicator()),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
