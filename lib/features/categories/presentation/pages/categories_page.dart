import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/category.dart';
import '../bloc/category_bloc.dart';
import '../bloc/category_event.dart';
import '../bloc/category_state.dart';
import '../widgets/categories_empty_view.dart';
import '../widgets/category_card.dart';
import '../widgets/category_form_dialog.dart';
import '../widgets/category_search_field.dart';
import '../widgets/category_summary.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  Future<void> _openForm(
    BuildContext context, {
    Category? category,
  }) async {
    final result = await showDialog<CategoryFormResult>(
      context: context,
      builder: (_) => CategoryFormDialog(category: category),
    );

    if (result == null || !context.mounted) return;

    if (category == null) {
      context.read<CategoryBloc>().add(
            CategoryEvent.createRequested(
              name: result.name,
              sortOrder: result.sortOrder,
            ),
          );
      return;
    }

    context.read<CategoryBloc>().add(
          CategoryEvent.updateRequested(
            id: category.id,
            name: result.name,
            sortOrder: result.sortOrder,
          ),
        );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    Category category,
  ) async {
    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف التصنيف'),
        content: Text('هل تريد حذف "${category.name}" نهائيًا؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          FilledButton.icon(
            onPressed: () => Navigator.pop(dialogContext, true),
            icon: const Icon(Icons.delete_outline),
            label: const Text('حذف'),
          ),
        ],
      ),
    );

    if (accepted != true || !context.mounted) return;
    context.read<CategoryBloc>().add(CategoryEvent.deleteRequested(category.id));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<CategoryBloc, CategoryState>(
      listenWhen: (previous, current) =>
          previous.message != current.message ||
          previous.errorMessage != current.errorMessage,
      listener: (context, state) {
        final text = state.errorMessage ?? state.message;
        if (text == null || text.isEmpty) return;

        final messenger = ScaffoldMessenger.of(context);
        messenger
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(text),
              behavior: SnackBarBehavior.floating,
            ),
          );

        context.read<CategoryBloc>().add(const CategoryEvent.messageConsumed());
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('التصنيفات'),
            actions: [
              IconButton(
                tooltip: 'تحديث',
                onPressed: () => context
                    .read<CategoryBloc>()
                    .add(const CategoryEvent.refreshRequested()),
                icon: const Icon(Icons.refresh_rounded),
              ),
              const SizedBox(width: 8),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: state.isMutating ? null : () => _openForm(context),
            icon: const Icon(Icons.add_rounded),
            label: const Text('إضافة تصنيف'),
          ),
          body: Stack(
            children: [
              _Body(
                state: state,
                onAdd: () => _openForm(context),
                onEdit: (category) => _openForm(context, category: category),
                onDelete: (category) => _confirmDelete(context, category),
                onStatusChanged: (category, value) {
                  context.read<CategoryBloc>().add(
                        CategoryEvent.statusChanged(
                          id: category.id,
                          isActive: value,
                        ),
                      );
                },
              ),
              if (state.isMutating)
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: LinearProgressIndicator(),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({
    required this.state,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
    required this.onStatusChanged,
  });

  final CategoryState state;
  final VoidCallback onAdd;
  final ValueChanged<Category> onEdit;
  final ValueChanged<Category> onDelete;
  final void Function(Category category, bool value) onStatusChanged;

  @override
  Widget build(BuildContext context) {
    if (state.status == CategoryStatus.initial ||
        (state.status == CategoryStatus.loading && state.categories.isEmpty)) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.status == CategoryStatus.failure && state.categories.isEmpty) {
      return Center(
        child: FilledButton.icon(
          onPressed: () => context
              .read<CategoryBloc>()
              .add(const CategoryEvent.loadRequested()),
          icon: const Icon(Icons.refresh_rounded),
          label: const Text('إعادة المحاولة'),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CategorySearchField(
            onChanged: (value) => context
                .read<CategoryBloc>()
                .add(CategoryEvent.searchChanged(value)),
          ),
          const SizedBox(height: 14),
          CategorySummary(categories: state.categories),
          const SizedBox(height: 16),
          Expanded(
            child: state.visibleCategories.isEmpty
                ? CategoriesEmptyView(
                    hasSearch: state.searchQuery.trim().isNotEmpty,
                    onAdd: onAdd,
                  )
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final width = constraints.maxWidth;
                      final columns = width >= 1200
                          ? 4
                          : width >= 850
                              ? 3
                              : width >= 560
                                  ? 2
                                  : 1;

                      return RefreshIndicator(
                        onRefresh: () async {
                          context
                              .read<CategoryBloc>()
                              .add(const CategoryEvent.refreshRequested());
                        },
                        child: GridView.builder(
                          physics: const AlwaysScrollableScrollPhysics(),
                          itemCount: state.visibleCategories.length,
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: columns,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            mainAxisExtent: 170,
                          ),
                          itemBuilder: (context, index) {
                            final category = state.visibleCategories[index];
                            return CategoryCard(
                              category: category,
                              onEdit: () => onEdit(category),
                              onDelete: () => onDelete(category),
                              onStatusChanged: (value) =>
                                  onStatusChanged(category, value),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
