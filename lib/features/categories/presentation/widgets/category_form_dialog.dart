import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../domain/entities/category.dart';

class CategoryFormResult {
  const CategoryFormResult({
    required this.name,
    required this.sortOrder,
  });

  final String name;
  final int sortOrder;
}

class CategoryFormDialog extends StatefulWidget {
  const CategoryFormDialog({
    this.category,
    super.key,
  });

  final Category? category;

  @override
  State<CategoryFormDialog> createState() => _CategoryFormDialogState();
}

class _CategoryFormDialogState extends State<CategoryFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _sortOrderController;

  bool get _isEditing => widget.category != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.category?.name ?? '');
    _sortOrderController = TextEditingController(
      text: (widget.category?.sortOrder ?? 0).toString(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _sortOrderController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    Navigator.of(context).pop(
      CategoryFormResult(
        name: _nameController.text.trim(),
        sortOrder: int.tryParse(_sortOrderController.text.trim()) ?? 0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_isEditing ? 'تعديل التصنيف' : 'إضافة تصنيف'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _nameController,
                autofocus: true,
                textInputAction: TextInputAction.next,
                maxLength: 50,
                decoration: const InputDecoration(
                  labelText: 'اسم التصنيف',
                  hintText: 'مثال: البرجر',
                  prefixIcon: Icon(Icons.category_outlined),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final clean = value?.trim() ?? '';
                  if (clean.isEmpty) return 'اسم التصنيف مطلوب';
                  if (clean.length < 2) return 'اسم التصنيف قصير جدًا';
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _sortOrderController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'ترتيب الظهور',
                  helperText: 'الأصغر يظهر أولًا في شاشة نقطة البيع',
                  prefixIcon: Icon(Icons.format_list_numbered_rounded),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  final number = int.tryParse(value ?? '');
                  if (number == null) return 'أدخل رقمًا صحيحًا';
                  return null;
                },
                onFieldSubmitted: (_) => _submit(),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton.icon(
          onPressed: _submit,
          icon: const Icon(Icons.save_outlined),
          label: Text(_isEditing ? 'حفظ التعديل' : 'إضافة'),
        ),
      ],
    );
  }
}
