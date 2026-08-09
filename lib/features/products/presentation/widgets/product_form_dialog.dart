import 'package:flutter/material.dart';

import '../../../../core/utils/money_formatter.dart';
import '../../domain/entities/product.dart';
import 'product_image_picker.dart';

class ProductFormResult {
  const ProductFormResult({
    required this.name,
    required this.categoryId,
    required this.priceMilli,
    required this.sortOrder,
    this.imagePath,
    this.barcode,
    this.description,
  });

  final String name;
  final int categoryId;
  final int priceMilli;
  final int sortOrder;
  final String? imagePath;
  final String? barcode;
  final String? description;
}

class ProductFormDialog extends StatefulWidget {
  const ProductFormDialog({
    required this.categories,
    this.product,
    super.key,
  });

  final Map<int, String> categories;
  final Product? product;

  @override
  State<ProductFormDialog> createState() => _ProductFormDialogState();
}

class _ProductFormDialogState extends State<ProductFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _name;
  late final TextEditingController _price;
  late final TextEditingController _barcode;
  late final TextEditingController _description;
  late final TextEditingController _sortOrder;

  int? _categoryId;
  String? _imagePath;

  @override
  void initState() {
    super.initState();

    final product = widget.product;

    _name = TextEditingController(text: product?.name ?? '');
    _price = TextEditingController(
      text: product == null
          ? ''
          : (product.priceMilli / 1000).toStringAsFixed(3),
    );
    _barcode = TextEditingController(text: product?.barcode ?? '');
    _description = TextEditingController(text: product?.description ?? '');
    _sortOrder = TextEditingController(text: '${product?.sortOrder ?? 0}');

    _categoryId = product?.categoryId ??
        (widget.categories.isEmpty ? null : widget.categories.keys.first);

    _imagePath = product?.imagePath;
  }

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    _barcode.dispose();
    _description.dispose();
    _sortOrder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.product == null ? 'إضافة منتج' : 'تعديل المنتج',
      ),
      content: SizedBox(
        width: 540,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                ProductImagePicker(
                  imagePath: _imagePath,
                  onChanged: (value) {
                    setState(() {
                      _imagePath = value;
                    });
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _name,
                  decoration: const InputDecoration(
                    labelText: 'اسم المنتج',
                    prefixIcon: Icon(Icons.fastfood_outlined),
                  ),
                  validator: (value) =>
                      value == null || value.trim().isEmpty
                          ? 'اسم المنتج مطلوب'
                          : null,
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  initialValue: _categoryId,
                  decoration: const InputDecoration(
                    labelText: 'التصنيف',
                    prefixIcon: Icon(Icons.category_outlined),
                  ),
                  items: widget.categories.entries
                      .map(
                        (e) => DropdownMenuItem(
                          value: e.key,
                          child: Text(e.value),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _categoryId = value;
                    });
                  },
                  validator: (value) =>
                      value == null ? 'اختر التصنيف' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _price,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'السعر',
                    prefixIcon: Icon(Icons.payments_outlined),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'السعر مطلوب';
                    }
                    if (MoneyFormatter.parseToMilli(value) < 0) {
                      return 'السعر غير صحيح';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _barcode,
                  decoration: const InputDecoration(
                    labelText: 'الباركود - اختياري',
                    prefixIcon: Icon(Icons.qr_code_2),
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _description,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    labelText: 'الوصف - اختياري',
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _sortOrder,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'ترتيب الظهور',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        FilledButton.icon(
          onPressed: () {
            if (!(_formKey.currentState?.validate() ?? false)) return;
            if (_categoryId == null) return;

            Navigator.pop(
              context,
              ProductFormResult(
                name: _name.text.trim(),
                categoryId: _categoryId!,
                priceMilli: MoneyFormatter.parseToMilli(_price.text),
                imagePath: _imagePath,
                barcode: _clean(_barcode.text),
                description: _clean(_description.text),
                sortOrder: int.tryParse(_sortOrder.text) ?? 0,
              ),
            );
          },
          icon: const Icon(Icons.save_outlined),
          label: const Text('حفظ'),
        ),
      ],
    );
  }

  String? _clean(String value) {
    final result = value.trim();
    return result.isEmpty ? null : result;
  }
}
