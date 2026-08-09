import 'package:flutter/material.dart';

class CategoriesEmptyView extends StatelessWidget {
  const CategoriesEmptyView({
    required this.hasSearch,
    required this.onAdd,
    super.key,
  });

  final bool hasSearch;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              hasSearch ? Icons.search_off_rounded : Icons.category_outlined,
              size: 76,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            Text(
              hasSearch ? 'لا توجد نتائج' : 'لا توجد تصنيفات بعد',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              hasSearch
                  ? 'جرّب البحث باسم مختلف.'
                  : 'أنشئ أول تصنيف لبدء تنظيم منتجات المطعم.',
              textAlign: TextAlign.center,
            ),
            if (!hasSearch) ...[
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add_rounded),
                label: const Text('إضافة أول تصنيف'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
